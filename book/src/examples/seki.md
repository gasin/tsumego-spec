# SEKI-001 — Seki with one eye on each side

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>Black to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/SEKI-001.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Alive\
**Optimal first moves** Black `aa`, `bc`, pass

  </section>
</div>

## Analysis

Black has three legal first moves. White lives after `aa`, `bc` or a pass. The first player to occupy the shared liberty `bc` allows the opponent to capture that player’s string.

## Optimal line

Both sides pass. Move 2 disables the pass resource and move 4 disables the ko resource. Two more passes restore the configuration after move 4 without changing either balance. The ruling at move 6 is Alive.

<ol class="move-sequence" role="list" data-line="SEKI-001">
  <li data-ply="0"><figure class="board"><img src="../assets/SEKI-001.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/SEKI-001-1.svg" alt="1. Black pass"><figcaption>1. Black pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/SEKI-001-2.svg" alt="2. White pass"><figcaption>2. White pass<span>Pass resource disabled</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/SEKI-001-3.svg" alt="3. Black pass"><figcaption>3. Black pass</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/SEKI-001-4.svg" alt="4. White pass"><figcaption>4. White pass<span>Ko resource disabled</span></figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/SEKI-001-5.svg" alt="5. Black pass"><figcaption>5. Black pass</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/SEKI-001-6.svg" alt="6. White pass"><figcaption>6. White pass<span>Alive</span></figcaption></figure></li>
</ol>
