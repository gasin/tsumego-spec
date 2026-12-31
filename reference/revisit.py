"""Shared first-revisit game for the second and third editions."""

from dataclasses import dataclass
from fractions import Fraction
from math import inf
from typing import Callable

from .arena import analyze_graph, graph, mix

DEAD, ALIVE = (-1,), (1,)


def certificates(rows):
    """Propagate finite wins using only board terminals and legal moves."""
    parents = [[] for _ in rows]
    proofs = [None] * len(rows)
    left = [len(edges) for _, _, edges in rows]
    queue = []
    for i, (_, end, edges) in enumerate(rows):
        if end:
            proofs[i] = (ALIVE if end == "Alive" else DEAD, 0)
            queue.append(i)
        for child, _, _ in edges:
            parents[child].append(i)
    for j in queue:
        result, depth = proofs[j]
        for i in parents[j]:
            if proofs[i] is not None:
                continue
            left[i] -= 1
            if (result == ALIVE) == rows[i][0] or left[i] == 0:
                proofs[i] = (result, depth + 1)
                queue.append(i)
    return proofs


def encode(score):
    if score == ALIVE:
        return "Alive"
    if score == DEAD:
        return "Dead"
    return list(map(str, score[1:]))


@dataclass(frozen=True)
class FirstRevisit:
    """Bind one resource calculation and ordering to both search and replay."""

    resource: Callable
    ko_key: Callable

    def cycle(self, rows, analysis, i, events, start, combine=mix, details=None):
        delay, dead = analysis
        lap = events[start:]
        delta = tuple(sum(x[k] for x in lap) for k in (0, 1))
        if delta != (0, 0):
            return ALIVE if delta > (0, 0) else DEAD
        rho = Fraction(0)
        if not any(k for _, k in lap):
            if not any(p for p, _ in lap):
                return ALIVE
            # A pass clears the ban. The repeated configuration keeps it.
            d, _, edges = rows[i]
            other = edges[-1][0]
            attack, defense = (other, i) if d else (i, other)
            if details is not None:
                details["reason"] = "balanced_pass_loop"
                if delay[defense] == inf:
                    details["ruling"] = {"kind": "infinite"}
                elif delay[defense] == 0:
                    details["ruling"] = {"kind": "zero", "escaped": defense not in dead}
                else:
                    details["ruling"] = {"kind": "finite", "attack": delay[attack],
                                         "defense": delay[defense]}
            if delay[defense] == inf:
                return ALIVE
            if defense in dead:
                return DEAD
            rho = combine(delay[attack], delay[defense])

        def word(part, k):
            return "".join("+" if e[k] > 0 else "-" for e in part if e[k])

        p, k = (self.resource(word(events[:start], j), word(lap, j)) for j in (0, 1))
        return self.ko_key(p, k, rho)

    def replay(self, rows, labels, analysis, moves, *, combine=mix):
        """Replay from the root. Reject any move after a board terminal or revisit."""
        seen, events = {}, []
        i = 0
        for ply in range(len(moves) + 1):
            defense, end, edges = rows[i]
            if end or i in seen:
                if ply < len(moves):
                    raise ValueError(f"Move after terminal at ply {ply}")
                if end:
                    return {"value": end, "reason": "board"}
                result = {"reason": "repetition", "first_seen_at": seen[i]}
                score = self.cycle(rows, analysis, i, events, seen[i], combine, details=result)
                return dict(result, value=encode(score))
            if ply == len(moves):
                return {"value": None, "reason": "open"}
            seen[i] = ply
            sign = 1 if defense else -1
            child, paid, passed = edges[labels[i].index(moves[ply])]
            events.append((sign * passed, -sign * paid))
            i = child

    def analyze(self, f, moves):
        """Evaluate a supplied line without searching for optimal main-game moves."""
        labels = []
        rows = graph(f, labels=labels)
        return self.replay(rows, labels, analyze_graph(rows), moves)

    def solve(self, f, limit=5_000_000):
        """Compute the value, all first moves and one optimal line on a small board."""
        labels = []
        rows = graph(f, labels=labels)
        return self.evaluate(rows, labels[0], analyze_graph(rows), certificates(rows), limit, labels=labels)

    def evaluate(self, rows, names, analysis, proofs, limit, combine=mix, *, start=0, labels=None):
        """Search each first move with a fresh window. Experiments can omit line recording."""
        delay = analysis.delay
        path, events, moves = {}, [], {}
        work = 0

        def witness(i):
            # Follow strictly decreasing distances in the same board proof.
            line = []
            if labels is not None:
                while proofs[i][1]:
                    result, depth = proofs[i]
                    j, child = next(
                        (j, child) for j, (child, _, _) in enumerate(rows[i][2])
                        if proofs[child] and proofs[child] == (result, depth - 1)
                    )
                    line.append(labels[i][j])
                    i = child
            return line

        def visit(i, lower=DEAD, upper=ALIVE):
            nonlocal work
            work += 1
            if work > limit:
                raise RuntimeError("minimax limit reached")
            defense, end, edges = rows[i]
            if end:
                return (DEAD if end == "Dead" else ALIVE), []
            if i in path:
                return self.cycle(rows, analysis, i, events, path[i], combine), []
            # Along a finite board proof the distance strictly decreases.
            # Reject the shortcut if it could revisit an earlier position.
            if path and proofs[i]:
                result, depth = proofs[i]
                if all(not proofs[j] or proofs[j][0] != result or proofs[j][1] >= depth
                       for j in path):
                    return result, witness(i)
            root = not path
            path[i] = len(events)
            best, line = None, []
            sign = 1 if defense else -1

            def priority(item):
                # Try ko replies early. The delay only orders siblings. In
                # particular, it cannot settle an ordinary main-game node.
                child, paid, passed = item[1]
                goal = -delay[child] if defense else delay[child]
                return not paid, goal, child not in path, passed

            ordered = enumerate(edges)
            if not root:
                ordered = sorted(ordered, key=priority)
            for j, (child, paid, passed) in ordered:
                events.append((sign * passed, -sign * paid))
                score, suffix = visit(child) if root else visit(child, lower, upper)
                events.pop()
                if root:
                    moves[names[j]] = score
                if best is None or (score > best if defense else score < best):
                    best = score
                    if labels is not None:
                        line = [labels[i][j], *suffix]
                if not root:
                    if defense:
                        lower = max(lower, best)
                    else:
                        upper = min(upper, best)
                    if lower >= upper:
                        break
            del path[i]
            return best, line

        result, line = visit(start)
        solution = {"value": encode(result), "moves": {m: encode(v) for m, v in moves.items()}}
        if labels is not None:
            terminal = self.replay(rows, labels, analysis, line, combine=combine)
            if terminal["value"] != solution["value"]:
                raise AssertionError("Principal variation does not attain its value")
            solution.update(terminal, line=line, optimal_moves=[m for m, v in moves.items() if v == result])
        return solution
