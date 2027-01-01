"""Two generations of read-only MCP over a real, offline stdio subprocess."""
from io import BytesIO
import json
from pathlib import Path
import subprocess
import sys
import unittest

from jsonschema import Draft202012Validator

from examples import agent_stdio as mcp
from lean4terms_agent import check, decode
from lean4terms_agent.contract import MAX_BYTES, encode
from scripts.agent_lawbench import renewal, ticket


def request(ident, method, modern=True, **params):
    if modern:
        params["_meta"] = {mcp.META + "protocolVersion": mcp.MODERN,
                           mcp.META + "clientCapabilities": {}}
    return dict(jsonrpc="2.0", id=ident, method=method, params=params)


class Transport(unittest.TestCase):
    def test_schema_discovery_and_process_roundtrip(self):
        queries = {"check_renewal_reply": renewal(None), "check_ticket_reply": ticket("success")}
        for modern in (True, False):
            start = request(1, "server/discover") if modern else request(
                1, "initialize", False, protocolVersion=mcp.LEGACY,
                capabilities={}, clientInfo=dict(name="test", version="1"))
            messages = [start]
            if not modern:
                messages.append(dict(jsonrpc="2.0", method="notifications/initialized"))
            messages.append(request(2, "tools/list", modern))
            for i, (name, query) in enumerate(queries.items(), 3):
                messages.append(request(i, "tools/call", modern, name=name, arguments=query))
            messages.extend([request(5, "tools/call", modern, name="check_ticket_reply", arguments=renewal(True)),
                             request(6, "tools/call", modern, name="pay", arguments={})])
            proc = subprocess.run([sys.executable, "-I", "-B", str(Path(mcp.__file__))],
                                  input=b"".join(encode(m) + b"\n" for m in messages),
                                  capture_output=True, timeout=45)
            self.assertEqual((proc.returncode, proc.stderr), (0, b""))
            replies = [decode(line) for line in proc.stdout.splitlines()]
            self.assertEqual([r["id"] for r in replies], list(range(1, 7)))
            first, listing = [r["result"] for r in replies[:2]]
            if modern:
                self.assertEqual(first["supportedVersions"], [mcp.MODERN])
                self.assertEqual(listing["resultType"], "complete")
                self.assertEqual(listing["cacheScope"], "private")
            else:
                self.assertEqual(first["protocolVersion"], mcp.LEGACY)
            self.assertEqual(first["capabilities"], {"tools": {}})
            self.assertEqual([t["name"] for t in listing["tools"]], list(queries))
            for tool, reply in zip(listing["tools"], replies[2:4], strict=True):
                self.assertTrue(tool["annotations"]["readOnlyHint"])
                self.assertFalse(tool["annotations"]["openWorldHint"])
                query = queries[tool["name"]]
                Draft202012Validator(tool["inputSchema"]).validate(query)
                body = reply["result"]
                self.assertFalse(body["isError"])
                self.assertEqual(json.loads(body["content"][0]["text"]), check(query))
                self.assertEqual(body["structuredContent"], check(query))
                Draft202012Validator(tool["outputSchema"]).validate(body["structuredContent"])
            self.assertTrue(replies[4]["result"]["isError"])
            self.assertEqual(replies[5]["error"]["code"], -32602)

    def test_malformed_messages_do_not_desynchronize_transport(self):
        obsolete = request(1, "tools/list")
        obsolete["params"]["_meta"][mcp.META + "protocolVersion"] = "2000-01-01"
        lines = [b"{" + b"0" * MAX_BYTES, b'{"id":1,"id":2}', b'null', encode(obsolete),
                 encode(request(2, "tools/list", False)), encode(request(3, "ping"))]
        out = BytesIO()
        mcp.serve(BytesIO(b"\n".join(lines)), out)
        results = list(map(decode, out.getvalue().splitlines()))
        self.assertEqual([r["error"]["code"] for r in results[:-1]],
                         [-32600, -32700, -32600, -32022, -32602])
        self.assertEqual(results[-1]["result"]["resultType"], "complete")
