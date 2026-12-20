# KO-004 — Two-stage ko with one approach move

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (defender)</span>
    </div>
    <figure class="board"><img src="../assets/KO-004.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (3/2, 3/2, −1/4, −1/4)\
**Optimal first move** White `ab`

  </section>
</div>

## First moves

| White’s first move | Value under optimal play |
|---|---|
| `ab` (optimal) | Ko (3/2, 3/2, −1/4, −1/4) |
| `bc` | Ko (1, 1/2, 0, 1/4) |
| pass | Ko (1/2, 3/2, 1/4, −1/4) |
| `ad`, `ae` | Ko (0, −1/2, 0, −1/4) |
| `ca` | Dead |

## Analysis

White defends. The pass mean for `ab` is 3/2, compared with 1 for the next best move, `bc`.

## Optimal line

White passes on move 11 and Black plays `ca` on move 12. Move 13 restores the configuration after move 7. The cycle balances are (0, 0) and the cycle contains two moves using threats. The pass trace is `++(-+)∞` and the ko trace is `+(+-)∞`.

<ol class="move-sequence" role="list" data-line="KO-004">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-004.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-004-optimal-1.svg" alt="1. White ab"><figcaption>1. White ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-004-optimal-2.svg" alt="2. Black aa (threat used)"><figcaption>2. Black aa (threat used)</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-004-optimal-3.svg" alt="3. White pass"><figcaption>3. White pass</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-004-optimal-4.svg" alt="4. Black ca"><figcaption>4. Black ca</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/KO-004-optimal-5.svg" alt="5. White pass"><figcaption>5. White pass</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/KO-004-optimal-6.svg" alt="6. Black bc"><figcaption>6. Black bc</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/KO-004-optimal-7.svg" alt="7. White ba"><figcaption>7. White ba</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../assets/KO-004-optimal-8.svg" alt="8. Black pass"><figcaption>8. Black pass</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../assets/KO-004-optimal-9.svg" alt="9. White ab"><figcaption>9. White ab</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../assets/KO-004-optimal-10.svg" alt="10. Black aa (threat used)"><figcaption>10. Black aa (threat used)</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../assets/KO-004-optimal-11.svg" alt="11. White pass"><figcaption>11. White pass</figcaption></figure></li>
  <li data-ply="12"><figure class="board"><img src="../assets/KO-004-optimal-12.svg" alt="12. Black ca"><figcaption>12. Black ca</figcaption></figure></li>
  <li data-ply="13"><figure class="board"><img src="../assets/KO-004-optimal-13.svg" alt="13. White ba (threat used)"><figcaption>13. White ba (threat used)<span>Ko</span></figcaption></figure></li>
</ol>

## Other lines

### Pass before the approach move (APP2-B)

**Outcome** Ko (1, 1/2, 0, 1/4)

White passes and Black replies at `ae`. This continuation departs from optimal play, so its outcome differs from the [value of the initial pass](#first-moves). Move 5 restores the configuration after move 3. Neither player passes during the cycle and each spends one threat.

<ol class="move-sequence" role="list" data-line="APP2-B">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-004.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/APP2-B-1.svg" alt="1. White pass"><figcaption>1. White pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/APP2-B-2.svg" alt="2. Black ae"><figcaption>2. Black ae</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/APP2-B-3.svg" alt="3. White ab"><figcaption>3. White ab</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/APP2-B-4.svg" alt="4. Black aa (threat used)"><figcaption>4. Black aa (threat used)</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/APP2-B-5.svg" alt="5. White ab (threat used)"><figcaption>5. White ab (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
