# KO-007 — Ten-thousand-year ko with an extra liberty

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/KO-007.svg" alt="Initial board"></figure>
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
| `ad` | Ko (1/2, 1/2, 1/4, 1/4) |
| `da`, `db` | Ko (1, 3/2, 0, −1/4) |
| `ba` | Alive |

## Analysis

The white stone at `ad` in the [original position](mannen.md) moves to `ae`, and the playable region now includes the vacant point `ad`. The extra playable point leaves the value at Ko (−1/2, 1/2, −1/4, 1/4).

As the attacker, White minimizes the pass mean μₚ. Passing gives −1/2, compared with 1/2 for `ad`.

## Optimal line

Move 2 disables the pass resource. White plays `ad` on move 3. Move 12 restores the configuration after move 10. The balanced cycle contains two moves using threats, giving Ko.

<ol class="move-sequence" role="list" data-line="KO-007">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-007.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-007-optimal-1.svg" alt="1. White pass"><figcaption>1. White pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-007-optimal-2.svg" alt="2. Black pass"><figcaption>2. Black pass<span>Pass resource disabled</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-007-optimal-3.svg" alt="3. White ad"><figcaption>3. White ad</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-007-optimal-4.svg" alt="4. Black ba"><figcaption>4. Black ba</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/KO-007-optimal-5.svg" alt="5. White pass"><figcaption>5. White pass</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/KO-007-optimal-6.svg" alt="6. Black pass"><figcaption>6. Black pass</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/KO-007-optimal-7.svg" alt="7. White aa"><figcaption>7. White aa</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../assets/KO-007-optimal-8.svg" alt="8. Black pass"><figcaption>8. Black pass</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../assets/KO-007-optimal-9.svg" alt="9. White da"><figcaption>9. White da</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../assets/KO-007-optimal-10.svg" alt="10. Black ba"><figcaption>10. Black ba</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../assets/KO-007-optimal-11.svg" alt="11. White aa (threat used)"><figcaption>11. White aa (threat used)</figcaption></figure></li>
  <li data-ply="12"><figure class="board"><img src="../assets/KO-007-optimal-12.svg" alt="12. Black ba (threat used)"><figcaption>12. Black ba (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
