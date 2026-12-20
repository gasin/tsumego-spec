# BENT-001 — Bent four in the corner

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>Black to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/BENT-001.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Dead\
**Optimal first move** Black pass

  </section>
</div>

## First moves

| Black’s first move | Value under optimal play |
|---|---|
| pass (optimal) | Dead |
| `ab` | Ko (0, −1/2, 0, −1/4) |
| `da` | Alive |

## Analysis

If Black opens at `ab`, optimal play thereafter leads to ko. Once consecutive passes disable both resources, Black can force capture against every reply.

## Optimal line

Two pairs of passes disable the pass resource and then the ko resource. White answers Black `ab` on move 5 with `da`. After Black `ab` on move 9, White cannot retake at `aa` because the ko resource is disabled. White passes in this line and Black captures the target at `ca` on move 11.

<ol class="move-sequence" role="list" data-line="BENT-001">
  <li data-ply="0"><figure class="board"><img src="../assets/BENT-001.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/BENT-OPT-1.svg" alt="1. Black pass"><figcaption>1. Black pass</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/BENT-OPT-2.svg" alt="2. White pass"><figcaption>2. White pass<span>Pass resource disabled</span></figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/BENT-OPT-3.svg" alt="3. Black pass"><figcaption>3. Black pass</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/BENT-OPT-4.svg" alt="4. White pass"><figcaption>4. White pass<span>Ko resource disabled</span></figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/BENT-OPT-5.svg" alt="5. Black ab"><figcaption>5. Black ab</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/BENT-OPT-6.svg" alt="6. White da"><figcaption>6. White da</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/BENT-OPT-7.svg" alt="7. Black ba"><figcaption>7. Black ba</figcaption></figure></li>
  <li data-ply="8"><figure class="board"><img src="../assets/BENT-OPT-8.svg" alt="8. White aa"><figcaption>8. White aa</figcaption></figure></li>
  <li data-ply="9"><figure class="board"><img src="../assets/BENT-OPT-9.svg" alt="9. Black ab"><figcaption>9. Black ab</figcaption></figure></li>
  <li data-ply="10"><figure class="board"><img src="../assets/BENT-OPT-10.svg" alt="10. White pass"><figcaption>10. White pass</figcaption></figure></li>
  <li data-ply="11"><figure class="board"><img src="../assets/BENT-OPT-11.svg" alt="11. Black ca"><figcaption>11. Black ca<span>Dead</span></figcaption></figure></li>
</ol>

## Other lines

### Immediate play at ab

**Outcome** Ko (0, −1/2, 0, −1/4)

Black `ab` on move 1 leads to ko with both resources enabled. Move 7 restores the configuration after move 5. The pass trace is empty and the ko trace is `(-+)∞`.

<ol class="move-sequence" role="list" data-line="BENT-DIRECT">
  <li data-ply="0"><figure class="board"><img src="../assets/BENT-001.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/BENT-DIRECT-1.svg" alt="1. Black ab"><figcaption>1. Black ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/BENT-DIRECT-2.svg" alt="2. White da"><figcaption>2. White da</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/BENT-DIRECT-3.svg" alt="3. Black ba"><figcaption>3. Black ba</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/BENT-DIRECT-4.svg" alt="4. White aa"><figcaption>4. White aa</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/BENT-DIRECT-5.svg" alt="5. Black ab"><figcaption>5. Black ab</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/BENT-DIRECT-6.svg" alt="6. White aa (threat used)"><figcaption>6. White aa (threat used)</figcaption></figure></li>
  <li data-ply="7"><figure class="board"><img src="../assets/BENT-DIRECT-7.svg" alt="7. Black ab (threat used)"><figcaption>7. Black ab (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
