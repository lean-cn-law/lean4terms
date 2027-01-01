"""Optional MCP stdio example for synthetic replies. No files in tool arguments."""
import sys
from importlib.metadata import version

from lean4terms_agent import check, decode, receipt_schema, request_schema
from lean4terms_agent.contract import MAX_BYTES, encode

MODERN = "2026-07-28"
LEGACY = "2025-11-25"
META = "io.modelcontextprotocol/"
SERVER = dict(name="lean4terms-synthetic-example", version=version("lean4terms"))
TOOLS = {
    "check_renewal_reply": ("renewal.v1", "Check a synthetic, per-cycle retention reply. No charge prediction."),
    "check_ticket_reply": ("ticket.v1", "Check the complete vector for tickets 1 through n−1 after refund 0."),
}


def tools():
    return [dict(name=key, description=summary + " Synthetic inputs only. Never authorizes an action.",
                 inputSchema=request_schema(version), outputSchema=receipt_schema(),
                 annotations=dict(readOnlyHint=True, destructiveHint=False,
                                  idempotentHint=True, openWorldHint=False))
            for key, (version, summary) in TOOLS.items()]


def error(code, message, ident=None, **extra):
    reply = dict(jsonrpc="2.0", error=dict(code=code, message=message, **extra))
    if ident is not None:
        reply["id"] = ident
    return reply


def call(version, request):
    try:
        if not isinstance(request, dict) or request.get("schema_version") != version:
            raise ValueError("wrong tool")
        record = check(request)
    except (ValueError, OSError, RecursionError):
        return dict(isError=True, content=[dict(type="text", text="Check the synthetic request and local catalog.")])
    return dict(isError=False, structuredContent=record,
                content=[dict(type="text", text=encode(record).decode())])


class Stdio:
    """Legacy initialization is per process. Modern requests carry their own metadata."""

    def __init__(self):
        self.legacy = None

    def respond(self, message):
        if (not isinstance(message, dict) or message.get("jsonrpc") != "2.0"
                or not isinstance(message.get("method"), str)):
            return error(-32600, "Invalid request")
        method, params = message["method"], message.get("params", {})
        if "id" not in message:
            if self.legacy == "starting" and method == "notifications/initialized":
                self.legacy = "ready"
            return None
        ident = message["id"]
        if type(ident) not in (int, str):
            return error(-32600, "Invalid request")
        if not isinstance(params, dict):
            return error(-32602, "Invalid params", ident)

        def reply(**result):
            if self.legacy is None:
                result.update(resultType="complete", _meta={META + "serverInfo": SERVER})
            return dict(jsonrpc="2.0", id=ident, result=result)

        if method == "initialize":
            if (self.legacy or not isinstance(params.get("protocolVersion"), str)
                    or not isinstance(params.get("clientInfo"), dict)
                    or not isinstance(params.get("capabilities"), dict)):
                return error(-32602, "Invalid initialization", ident)
            self.legacy = "starting"
            return reply(protocolVersion=LEGACY, capabilities={"tools": {}}, serverInfo=SERVER)
        if self.legacy is None:
            meta = params.get("_meta")
            if not isinstance(meta, dict) or not isinstance(meta.get(META + "protocolVersion"), str):
                return error(-32602, "Missing protocol version", ident)
            version = meta[META + "protocolVersion"]
            if version != MODERN:
                return error(-32022, "Unsupported protocol version", ident,
                             data=dict(supported=[MODERN], requested=version))
            if not isinstance(meta.get(META + "clientCapabilities"), dict):
                return error(-32602, "Missing client capabilities", ident)
            if method == "server/discover":
                return reply(supportedVersions=[MODERN], capabilities={"tools": {}},
                             ttlMs=0, cacheScope="private")
        elif self.legacy != "ready" and method != "ping":
            return error(-32600, "Initialization incomplete", ident)
        if method == "ping":
            return reply()
        if method == "tools/list":
            if "cursor" in params:
                return error(-32602, "Invalid cursor", ident)
            cache = {} if self.legacy else dict(ttlMs=0, cacheScope="private")
            return reply(tools=tools(), **cache)
        if method == "tools/call":
            name = params.get("name")
            if not isinstance(name, str) or name not in TOOLS:
                return error(-32602, "Unknown tool", ident)
            return reply(**call(TOOLS[name][0], params.get("arguments")))
        return error(-32601, "Method not found", ident)


def serve(source, sink):
    protocol = Stdio()
    while line := source.readline(MAX_BYTES + 1):
        if len(line) > MAX_BYTES:
            while line and not line.endswith(b"\n"):
                line = source.readline(MAX_BYTES + 1)
            result = error(-32600, "Message too large")
        else:
            try:
                message = decode(line)
            except ValueError:
                result = error(-32700, "Parse error")
            else:
                result = protocol.respond(message)
        if result is not None:
            sink.write(encode(result) + b"\n")
            sink.flush()


if __name__ == "__main__":
    serve(sys.stdin.buffer, sys.stdout.buffer)
