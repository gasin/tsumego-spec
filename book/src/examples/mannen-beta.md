# KO-008 — A tie resolved by the pass correction

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>Black to move (defender)</span>
    </div>
    <figure class="board"><img src="../assets/KO-008.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (0, −1/2, 1, −1/4)\
**Optimal first move** Black pass

  </section>
</div>

## First moves

| Black’s first move | Value under optimal play |
|---|---|
| pass (optimal) | Ko (0, −1/2, 1, −1/4) |
| `da`, `db` | Ko (0, −1/2, 0, −1/4) |
| `ac` | Ko (−1/2, 1/2, −1/4, 1/4) |
| `ad` | Ko (−1, −3/2, 0, 1/4) |
| `aa` | Dead |

## Analysis

A Black pass, `da` and `db` give the same means for both resources and the same ko trace `(-+)∞`. After a Black pass, White passes later. The finite pass trace `+-` has balance 0 and correction 1. The other two lines contain no passes and have correction 0. **Passing is the unique optimal move for Black.** See [discounted valuation](../rationale/model.md#discounted-valuation).

## Optimal line

After Black passes, White plays `ac` and Black replies at `ad`. White passes on move 4, equalizing the pass balance. Black plays `da`. Move 8 restores the configuration after move 6. Black spends the first threat of the cycle and White the second.

<ol class="move-sequence" role="list" data-line="KO-008">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-008.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-008-optimal-1.svg" alt="1. Black pass"><figcaption>1. Black pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-008-optimal-2.svg" alt="2. White ac"><figcaption>2. White ac</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-008-optimal-3.svg" alt="3. Black ad"><figcaption>3. Black ad</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-008-optimal-4.svg" alt="4. White pass"><figcaption>4. White pass</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/KO-008-optimal-5.svg" alt="5. Black da"><figcaption>5. Black da</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/KO-008-optimal-6.svg" alt="6. White aa"><figcaption>6. White aa</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/KO-008-optimal-7.svg" alt="7. Black ba (threat used)"><figcaption>7. Black ba (threat used)</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../assets/KO-008-optimal-8.svg" alt="8. White aa (threat used)"><figcaption>8. White aa (threat used)<span>Ko</span></figcaption></figure></li>
</ol>

## Other lines

### Black opens at da

**Outcome** Ko (0, −1/2, 0, −1/4)

After Black `da`, move 4 restores the configuration after move 2. Black spends the first threat. Neither side passes. The ko coefficients are the same as for an initial pass, but the pass correction is 0.

<ol class="move-sequence" role="list" data-line="KO-008-DA">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-008.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-008-DA-1.svg" alt="1. Black da"><figcaption>1. Black da</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-008-DA-2.svg" alt="2. White aa"><figcaption>2. White aa</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-008-DA-3.svg" alt="3. Black ba (threat used)"><figcaption>3. Black ba (threat used)</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-008-DA-4.svg" alt="4. White aa (threat used)"><figcaption>4. White aa (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
