"""Check proposed replies on synthetic data only. No account or transaction access."""
import argparse
import sys

from . import check, compare, decode, describe, receipt_schema, replay
from .contract import MAX_BYTES, VERSIONS, Rejected, encode, fail


def read(name):
    if name == "-":
        data = sys.stdin.buffer.read(MAX_BYTES + 1)
    else:
        with open(name, "rb") as stream:
            data = stream.read(MAX_BYTES + 1)
    return decode(data)


def main(argv=None):
    parser = argparse.ArgumentParser(prog="lean4terms-agent", description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    sub.add_parser("list", help="list supported request versions")
    sub.add_parser("describe", help="return the JSON contract and provenance").add_argument(
        "version", choices=[*VERSIONS, "agent-receipt.v1"])
    for command, help_text in [("check", "check a proposed reply"),
                               ("replay", "recompute a saved receipt against the current request"),
                               ("compare", "audit a batch plan against full recomputation")]:
        p = sub.add_parser(command, help=help_text)
        p.add_argument("file", metavar="FILE", help="UTF-8 JSON or - for stdin")
        if command == "replay":
            p.add_argument("--against", required=True, metavar="REQUEST")
        if command != "compare":
            p.add_argument("--generation", type=int, default=0, help="receiver's evidence generation")
    args = parser.parse_args(argv)
    if args.command == "replay" and args.file == args.against == "-":
        parser.error("only one input may use stdin")
    try:
        if args.command == "list":
            result = dict(versions=list(VERSIONS))
        elif args.command == "describe":
            result = receipt_schema() if args.version == "agent-receipt.v1" else describe(args.version)
        elif args.command == "check":
            result = check(read(args.file), generation=args.generation)
        elif args.command == "replay":
            result = replay(read(args.file), current=read(args.against), generation=args.generation)
        else:
            batch = read(args.file)
            if not isinstance(batch, dict) or batch.keys() != {"previous", "current"}:
                fail("invalid_batch")
            result = compare(**batch)
        sys.stdout.buffer.write(encode(result) + b"\n")
        return 0
    except (OSError, ValueError, RecursionError, KeyError) as exc:
        code = str(exc) if isinstance(exc, Rejected) else "input_or_resource_error"
        sys.stderr.buffer.write(encode(dict(status="failed", error=code)) + b"\n")
        return 3


if __name__ == "__main__":
    sys.exit(main())
