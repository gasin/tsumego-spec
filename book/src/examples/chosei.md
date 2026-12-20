# CHOSEI-001 — Eternal life (chōsei)

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/CHOSEI-001.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Alive\
**Optimal first moves** White `ea`, pass

  </section>
</div>

## First moves

| White’s first move | Value under optimal play |
|---|---|
| `ea`, pass (optimal) | Alive |

## Analysis

Black lives whether White attacks at `ea` or passes. The line starting at `ea` repeats through placements alone.

## Optimal line

White plays `fa` on move 3. Black `ca` on move 4 restores the initial configuration. The cycle contains neither a pass nor a move using a threat, so the ruling is Alive.

<ol class="move-sequence" role="list" data-line="CHOSEI-001">
  <li data-ply="0"><figure class="board"><img src="../assets/CHOSEI-001.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/CHOSEI-001-optimal-1.svg" alt="1. White ea"><figcaption>1. White ea</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/CHOSEI-001-optimal-2.svg" alt="2. Black da"><figcaption>2. Black da</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/CHOSEI-001-optimal-3.svg" alt="3. White fa"><figcaption>3. White fa</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/CHOSEI-001-optimal-4.svg" alt="4. Black ca"><figcaption>4. Black ca<span>Alive</span></figcaption></figure></li>
</ol>
