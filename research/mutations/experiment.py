"""A second evaluator for the selected clause queries. Inputs are local, synthetic observations."""
from itertools import product
from typing import NamedTuple

from lean4terms.studies import require

CODES = tuple(f"M{x:02}" for x in range(1, 11))
MODAL = {"power": "duty", "permission": "duty", "possibility": "duty", "duty": "permission"}
NEGATE = {"ban": "permission", "permission": "ban"}
LIMITS = {"永久注销": 7, "视为撤回注销申请": 14}
FEES = {"手续费三成": 30, "手续费五成": 50, "手续费八成": 80}
TRUTH = "-?+"  # ordered by truth, so min is conjunction and max is disjunction


class Change(NamedTuple):
    code: str
    arg: int | str | None = None


class Answer(NamedTuple):
    scope: str
    mirror: str = "?"
    consequence: int | str | None = None


def plan(rule):
    """One change per occurrence. Ineligible operators stay visible in the report."""
    if rule["actor"] != rule["counterpart"]:
        yield Change("M01")
    if rule["force"] in NEGATE:
        yield Change("M02")
    if rule["force"] in MODAL:
        yield Change("M03")
    for i in range(len(rule["excluded"])):
        yield Change("M04", i)
    for i in range(len(rule["required"])):
        yield Change("M05", i)
    if len(rule["any_of"]) >= 2 or (not rule["any_of"] and len(rule["required"]) >= 2):
        yield Change("M06")
    if rule["action"] in LIMITS:
        yield Change("M07")
    if rule["action"] in FEES:
        yield Change("M08")
    if rule["force"] == "priority" and rule["overrides"]:
        yield Change("M09")
    yield Change("M10", "+")
    yield Change("M10", "-")


def edit(rule, change):
    """Never update the exported object or the valuation of a removed input."""
    code, arg = change
    if code == "M01":
        return dict(rule, actor=rule["counterpart"], counterpart=rule["actor"])
    if code in ("M02", "M03"):
        return dict(rule, force=(NEGATE if code == "M02" else MODAL)[rule["force"]])
    if code in ("M04", "M05"):
        key = "excluded" if code == "M04" else "required"
        items = rule[key]
        return {**rule, key: items[:arg] + items[arg+1:]}
    if code == "M06":
        if rule["any_of"]:
            return dict(rule, required=rule["required"] + rule["any_of"], any_of=[])
        return dict(rule, required=[], any_of=rule["required"])
    return rule


def gate(rule, facts):
    def value(key):
        return TRUTH.index(facts.get(key, "?"))
    parts = [value(key) for key in rule["required"]]
    parts.extend(2 - value(key) for key in rule["excluded"])
    if rule["any_of"]:
        parts.append(max(map(value, rule["any_of"])))
    return min(parts, default=2)


def query(clause, rules, target, facts):
    priority = target["force"] == "priority"
    fields = ("actor", "force", "action", "way") + (() if priority else ("counterpart",))
    selected = [r for r in rules if all(r[k] == target[k] for k in fields)
                and r["reading"] in ("common", target["reading"])]
    local = max((gate(r, facts) for r in selected), default=1)
    if not priority or local == 0:
        return TRUTH[local]
    reference, = target["overrides"]
    if reference not in clause["needs"] or facts["verifiedScope"] != "+":
        return "?"
    return TRUTH[max((gate(r, facts) for r in selected if reference in r["overrides"]), default=1)]


def observe(clause, rules, target, mirror, facts, change=None):
    result = query(clause, rules, target, facts)
    if result == "?" and change and change.code == "M10":
        result = change.arg
    other = query(clause, rules, mirror, facts) if mirror else "?"
    detail = None
    if result == "+" and target["action"] in FEES:
        fee = FEES[target["action"]]
        detail = 100 - fee if change == Change("M08") else fee
    if result == "+" and target["force"] == "priority":
        detail = "general" if change == Change("M09") else "special"
    return Answer(result, other, detail)


def days(limit, day):
    """Joint outcome of the two Quark editions. Move just the selected endpoint."""
    before = 7 < day <= 14
    after = (7 <= day <= 14) if limit == 7 else (7 < day < 14)
    return tuple(Answer("+" if flag else "-") for flag in (before, after))


def compare(row, clause, change, value):
    rules = clause["rules"]
    index = row["index"]
    target = rules[index]
    if change.code == "M07":
        return days(LIMITS[target["action"]], value)
    facts = dict(zip(row["inputs"], value, strict=True))
    new = edit(target, change)
    mirror = new if change.code in ("M01", "M02", "M03") else None
    changed = rules[:index] + [new] + rules[index+1:]
    return (observe(clause, rules, target, mirror, facts),
            observe(clause, changed, target, mirror, facts, change))


def evaluate(row, clause, change):
    """Keep a short account for readers and the entire finite table for Lean."""
    if change.code == "M07":
        seed = (7, 8, 14, 15)
        controls = (6, 13)
        domain = range(16)
    else:
        seed, controls = row["seed"], row["controls"]
        domain = map("".join, product(TRUTH, repeat=len(row["inputs"])))
    table = {value: compare(row, clause, change, value) for value in domain}
    if change.code != "M07":
        for value, expected in {**seed, **controls}.items():
            require(table[value][0].scope == expected, f"{row['id']}: original at {value}")
    differences = [key for key, (before, after) in table.items() if before != after]
    in_seed = [v for v in seed if v in differences]
    added = [v for v in controls if v in differences]
    status = ("seed" if in_seed else "control" if added else
              "survived" if differences else "equivalent_in_domain")
    witness = (in_seed or added or differences or [None])[0]
    examples = {k: table[k] for k in (*seed, *controls)}
    if witness is not None:
        examples[witness] = table[witness]
    record = dict(code=change.code, arg=change.arg, status=status, domain=len(table),
                  differences=len(differences), seed_hits=in_seed, control_hits=added,
                  witness=witness, examples=[dict(input=k, original=a._asdict(), mutant=b._asdict())
                                             for k, (a, b) in examples.items()])
    return record, table
