# KO-002 — Two-stage ko

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>Black to move (defender)</span>
    </div>
    <figure class="board"><img src="../assets/KO-002.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (1/2, 1/2, 1/4, 1/4)\
**Optimal first move** Black `aa`

  </section>
</div>

## First moves

| Black’s first move | Value under optimal play | Illustrated variations and outcomes |
|---|---|---|
| `aa` (optimal) | Ko (1/2, 1/2, 1/4, 1/4) | [Black retakes the first ko](#black-retakes-the-first-ko) — Ko (0, 1/2, 0, 1/4)<br>[White retakes the second ko](#white-retakes-the-second-ko) — Ko (1, 1/2, 0, 1/4) |
| `cb`, `da` | Dead | — |
| pass | Dead | [Black passes first](#black-passes-first) — Dead |

## Analysis

A direct ko repeats through recaptures at the same site. Under optimal play, Black’s opening move at `aa` leads to ko. Black’s pass allows play to switch to a second ko. White’s pass restores the initial configuration. The complete cycle covers both ko fights and both passes.

## Optimal line

Black passes on move 3. White starts the second ko at `cb`. Black spends a threat to retake at `bb`. White’s pass on move 6 restores the initial configuration. Both cycle balances are zero and both traces are `(+-)∞`.

<ol class="move-sequence" role="list" data-line="KO-002">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-002.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/TWO-B-1.svg" alt="1. Black aa"><figcaption>1. Black aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/TWO-B-2.svg" alt="2. White ba (threat used)"><figcaption>2. White ba (threat used)</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/TWO-B-3.svg" alt="3. Black pass"><figcaption>3. Black pass</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/TWO-B-4.svg" alt="4. White cb"><figcaption>4. White cb</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/TWO-B-5.svg" alt="5. Black bb (threat used)"><figcaption>5. Black bb (threat used)</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/TWO-B-6.svg" alt="6. White pass"><figcaption>6. White pass<span>Ko</span></figcaption></figure></li>
</ol>

## Other lines

### Black passes first

**Outcome** Dead

White can force Dead with `cb`. White’s pass on move 4 restores the initial configuration. The passes balance but only Black has spent a threat. The ruling is Dead even though the black target is still on the board.

<ol class="move-sequence" role="list" data-line="TWO-PASS">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-002.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/TWO-PASS-1.svg" alt="1. Black pass"><figcaption>1. Black pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/TWO-PASS-2.svg" alt="2. White cb"><figcaption>2. White cb</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/TWO-PASS-3.svg" alt="3. Black bb (threat used)"><figcaption>3. Black bb (threat used)</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/TWO-PASS-4.svg" alt="4. White pass"><figcaption>4. White pass<span>Dead</span></figcaption></figure></li>
</ol>

### Black retakes the first ko

**Outcome** Ko (0, 1/2, 0, 1/4)

Black’s recapture at `aa` on move 3 restores the configuration after move 1. No pass occurs, so the pass mean is 0.

<ol class="move-sequence" role="list" data-line="TWO-A">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-002.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/TWO-A-1.svg" alt="1. Black aa"><figcaption>1. Black aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/TWO-A-2.svg" alt="2. White ba (threat used)"><figcaption>2. White ba (threat used)</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/TWO-A-3.svg" alt="3. Black aa (threat used)"><figcaption>3. Black aa (threat used)<span>Ko</span></figcaption></figure></li>
</ol>

### White retakes the second ko

**Outcome** Ko (1, 1/2, 0, 1/4)

White’s recapture at `cb` on move 6 restores the configuration after move 4. The cycle contains no passes. Black’s pass on move 3 remains in the finite prefix.

<ol class="move-sequence" role="list" data-line="TWO-C">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-002.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/TWO-C-1.svg" alt="1. Black aa"><figcaption>1. Black aa</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/TWO-C-2.svg" alt="2. White ba (threat used)"><figcaption>2. White ba (threat used)</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/TWO-C-3.svg" alt="3. Black pass"><figcaption>3. Black pass</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/TWO-C-4.svg" alt="4. White cb"><figcaption>4. White cb</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/TWO-C-5.svg" alt="5. Black bb (threat used)"><figcaption>5. Black bb (threat used)</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/TWO-C-6.svg" alt="6. White cb (threat used)"><figcaption>6. White cb (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
