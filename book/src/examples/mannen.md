# KO-005 — Ten-thousand-year ko

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/KO-005.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (−1/2, 1/2, −1/4, 1/4)\
**Optimal first move** White pass

  </section>
</div>

## First moves

| White’s first move | Value under optimal play |
|---|---|
| pass (optimal) | Ko (−1/2, 1/2, −1/4, 1/4) |
| `da`, `db` | Ko (0, 1/2, 0, 1/4) |
| `ba` | Alive |

## Analysis

White attacks and prefers the smaller pass mean. It is 0 for `da` and `db`, and −1/2 for a pass.

## Optimal line

Move 2 disables the pass resource and fixes the trace `(−+)∞`. Move 6 restores the configuration after move 4 and fixes the ko trace `(+−)∞`.

<ol class="move-sequence" role="list" data-line="KO-005">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-005.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/MAN-B-1.svg" alt="1. White pass"><figcaption>1. White pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/MAN-B-2.svg" alt="2. Black pass"><figcaption>2. Black pass<span>Pass resource disabled</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/MAN-B-3.svg" alt="3. White da"><figcaption>3. White da</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/MAN-B-4.svg" alt="4. Black ba"><figcaption>4. Black ba</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/MAN-B-5.svg" alt="5. White aa (threat used)"><figcaption>5. White aa (threat used)</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/MAN-B-6.svg" alt="6. Black ba (threat used)"><figcaption>6. Black ba (threat used)<span>Ko</span></figcaption></figure></li>
</ol>

## Other lines

### Immediate attack (MAN-A)

**Outcome** Ko (0, 1/2, 0, 1/4)

If White opens at `da`, move 4 restores the configuration after move 2. No pass occurs, so the pass mean is 0.

<ol class="move-sequence" role="list" data-line="MAN-A">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-005.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/MAN-A-1.svg" alt="1. White da"><figcaption>1. White da</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/MAN-A-2.svg" alt="2. Black ba"><figcaption>2. Black ba</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/MAN-A-3.svg" alt="3. White aa (threat used)"><figcaption>3. White aa (threat used)</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/MAN-A-4.svg" alt="4. Black ba (threat used)"><figcaption>4. Black ba (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
