"""Compare the proposed refund process to an independent finite enumeration."""
from collections import Counter
from itertools import product
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
OPTIONS = (None, False, True)
MINUTES = (None, 0, 1482, 2879, 2880, 2922, 17279, 17280)
BALANCES = (None, 0, 1, 2000, 8000, 10000, 10001, 189600, 316000)


def show(value):
    if value is None:
        return "?"
    if isinstance(value, bool):
        return str(int(value))
    return str(value)


def histories():
    """Build batches as sets of IDs, without simulating a numeric cutoff."""
    for old, i, added, gate, approved, j, live in product(
            range(4), range(4), range(3), (False, True), (False, True), range(7), (False, True)):
        before = set(range(old))
        arrivals = set(range(old, old + added))
        settled = i in before and gate and approved
        remaining = before.difference({i}) if settled else before
        filing = remaining if settled else remaining | arrivals
        success = remaining | arrivals
        yield ("queue", old, i, added, gate, approved, j, live, settled,
               live and j in filing, live and j in success, live and not settled and j in success)


def joint_histories(max_issued=6):
    """Use actual sets of tickets at filing, success and observation, not a cutoff test."""
    for n in range(2, max_issued + 1):
        for filed in range(1, n + 1):
            for paid in range(filed, n + 1):
                present = set(range(filed)) - {0}
                arrived = set(range(filed, paid))
                for mask in range(2 ** (n - 1)):
                    live = {i for i in range(1, n) if mask & (1 << (i - 1))}

                    def bits(members):
                        return "".join(show(i in members) for i in range(1, n))

                    yield ("joint", n, filed, paid, bits(live), bits(live & present),
                           bits(live & (present | arrived)))


def decisions():
    for minute, whole, service in product(MINUTES, OPTIONS, OPTIONS):
        slot = "verify"
        if whole is False:
            slot = "wholeOrder"
        elif whole and minute is not None:
            if minute >= 12 * 24 * 60:
                slot = "closed"
            elif minute >= 2 * 24 * 60:
                slot = "charged"
            elif service is not None:
                slot = "free" if service else "contact"
        yield ("slot", minute, whole, service, slot)
    for gate, omission, match in product(OPTIONS, repeat=3):
        if None in (omission, match):
            route = "verify"
        elif omission or match:
            route = "both" if omission and match else ("disclosure" if omission else "duplicate")
        else:
            route = {None: "verify", False: "other", True: "ordinary"}[gate]
        yield ("triage", gate, omission, match, route, gate is True and omission is False and match is False)


def cash():
    for due, seen in product(BALANCES, repeat=2):
        delta = None
        if None not in (due, seen) and seen <= due:
            delta = due - seen
        yield ("cash", due, seen, delta)
    for base in (*range(101), 10001, 200000, 256000):
        for rate in (20, 30, 80):
            charge, _ = divmod(base * rate, 100)
            yield ("fee", base, rate, charge, base - charge)


PROGRAM = """
namespace Ticket
private def yes (v : Bool) := if v then "1" else "0"
private def truth : Option Bool → String := fun v => (v.map yes).getD "?"
private def number : Option Nat → String := fun v => (v.map toString).getD "?"
private def row (items : List String) : IO Unit := IO.println ("ROW " ++ String.intercalate " " items)
private def cases3 : List (Option Bool) := [none, some false, some true]
#eval show IO Unit from do
  for old in [0:4] do
    for i in [0:4] do
      for n in [0:3] do
        for g in [false, true] do
          for ok in [false, true] do
            let s := buy empty old
            let a := resolve .filing s i g n ok
            let b := resolve .success s i g n ok
            for j in [0:7] do
              for live in [false, true] do
                row ["queue", toString old, toString i, toString n, yes g, yes ok, toString j, yes live,
                     yes (a.paid.contains i), yes (cohort a j live), yes (cohort b j live),
                     yes (once b j live)]
  for n in [2:7] do
    let ids := (List.range (n-1)).map Nat.succ
    for filed in [1:n+1] do
      for paid in [filed:n+1] do
        let state := fun mode ↦
          buy (resolve mode (buy empty filed) 0 true (paid-filed) true) (n-paid)
        for mask in [0:2^(n-1)] do
          let gate := fun i : Nat ↦ mask.testBit (i-1)
          let bits := fun f : Nat → Bool ↦ String.join (ids.map fun i ↦ yes (f i))
          let live := fun mode i ↦ cohort (state mode) i (gate i)
          if bits (live .filing) != bits (joint filed gate) ||
              bits (live .success) != bits (joint paid gate) then
            throw (IO.userError "joint answers disagree with the ledger")
          row ["joint", toString n, toString filed, toString paid, bits gate,
               bits (live .filing), bits (live .success)]
  for t in [none, some 0, some 1482, some 2879, some 2880, some 2922, some 17279, some 17280] do
    for w in cases3 do
      for s in cases3 do
        row ["slot", number t, truth w, truth s, (reprStr (wanzhou t w s)).splitOn "." |>.getLast!]
  for g in cases3 do
    for m in cases3 do
      for d in cases3 do
        let state := process .filing (buy empty 1) 0 1 g m d
        row ["triage", truth g, truth m, truth d, (reprStr (triage g m d)).splitOn "." |>.getLast!,
             yes (state.paid.contains 0)]
  let amounts := [none, some 0, some 1, some 2000, some 8000, some 10000, some 10001,
                  some 189600, some 316000]
  for target in amounts do
    for seen in amounts do
      row ["cash", number target, number seen, number (supplement target seen)]
  for base in (List.range 101 ++ [10001, 200000, 256000]) do
    for p in [20, 30, 80] do
      row ["fee", toString base, toString p, toString (fee base p), toString (afterFee base p)]
end Ticket
"""


def compare():
    program = (HERE / "Ticket.lean").read_text(encoding="utf8") + PROGRAM
    proc = subprocess.run(["lake", "env", "lean", "--stdin"], cwd=ROOT,
                          input=program.encode(), capture_output=True)
    if proc.returncode:
        raise RuntimeError((proc.stdout + proc.stderr).decode(errors="replace")[:1600])
    actual = [line[4:] for line in proc.stdout.decode().splitlines() if line.startswith("ROW ")]
    counts = Counter()
    contrasts = Counter()
    samples = [*histories(), *joint_histories(), *decisions(), *cash()]
    for sample, line in zip(samples, actual, strict=True):
        expected = " ".join(map(show, sample))
        if expected != line:
            raise ValueError((expected, line))
        counts[sample[0]] += 1
        if sample[0] == "queue":
            filing, success, once = sample[-3:]
            contrasts["changed_during_wait"] += filing != success
            contrasts["original_blocked_by_once"] += filing and not once
    print("Matched Lean", dict(counts), dict(contrasts))
    return samples


if __name__ == "__main__":
    compare()
