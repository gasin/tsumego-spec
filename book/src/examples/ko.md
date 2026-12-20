# KO-001 — Direct ko

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/KO-001.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (0, 1/2, 0, 1/4)\
**Optimal first move** White `ba`

  </section>
</div>

## First moves

| White’s first move | Value under optimal play |
|---|---|
| `ba` (optimal) | Ko (0, 1/2, 0, 1/4) |
| `ca`, pass | Alive |

## Analysis

Under optimal play, White’s opening move at `ba` leads to ko. After a pass or `ca`, Black lives by playing `ba`.

## Optimal line

Black answers White `ba` with `ca`. The ko bans after moves 1 and 3 differ. Move 4 restores the configuration after move 2. The cycle contains no passes. White spends a threat first and Black second. The pass trace is empty and the ko trace is `(+-)∞`.

<ol class="move-sequence" role="list" data-line="KO-001">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-001.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-001-1.svg" alt="1. White ba"><figcaption>1. White ba</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-001-2.svg" alt="2. Black ca"><figcaption>2. Black ca</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-001-3.svg" alt="3. White ba (threat used)"><figcaption>3. White ba (threat used)</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-001-4.svg" alt="4. Black ca (threat used)"><figcaption>4. Black ca (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
