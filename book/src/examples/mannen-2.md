# KO-006 — Ten-thousand-year ko with aa vacant

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/KO-006.svg" alt="Initial board"></figure>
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
| `aa` | Ko (1/2, 1/2, 1/4, 1/4) |
| `da`, `db` | Alive |

## Analysis

The white stone at `aa` in the [original position](mannen.md) is absent and there is a black stone at `ba`. Although White can now play `aa`, the game value remains Ko (−1/2, 1/2, −1/4, 1/4).

As the attacker, White minimizes the pass mean μₚ. Passing gives −1/2, compared with 1/2 for `aa`.

## Optimal line

Move 2 disables the pass resource. Move 8 restores the configuration after move 6. Both players use threats in the balanced cycle, giving Ko.

<ol class="move-sequence" role="list" data-line="KO-006">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-006.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-006-optimal-1.svg" alt="1. White pass"><figcaption>1. White pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-006-optimal-2.svg" alt="2. Black pass"><figcaption>2. Black pass<span>Pass resource disabled</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-006-optimal-3.svg" alt="3. White aa"><figcaption>3. White aa</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-006-optimal-4.svg" alt="4. Black pass"><figcaption>4. Black pass</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/KO-006-optimal-5.svg" alt="5. White da"><figcaption>5. White da</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/KO-006-optimal-6.svg" alt="6. Black ba"><figcaption>6. Black ba</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/KO-006-optimal-7.svg" alt="7. White aa (threat used)"><figcaption>7. White aa (threat used)</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../assets/KO-006-optimal-8.svg" alt="8. Black ba (threat used)"><figcaption>8. Black ba (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
