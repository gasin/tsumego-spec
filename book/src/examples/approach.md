# KO-003 — One-step approach ko

<div class="problem-layout">
  <section aria-labelledby="problem">
    <div class="problem-heading">
      <h2 id="problem"><a class="header" href="#problem">Problem</a></h2>
      <span>White to move (attacker)</span>
    </div>
    <figure class="board"><img src="../assets/KO-003.svg" alt="Initial board"></figure>
  </section>
  <section aria-labelledby="solution">
    <h2 id="solution"><a class="header" href="#solution">Solution</a></h2>

**Game value** Ko (1, 1/2, 0, 1/4)\
**Optimal first move** White `ab`

  </section>
</div>

## First moves

| White’s first move | Value under optimal play |
|---|---|
| `ab` (optimal) | Ko (1, 1/2, 0, 1/4) |
| `ca`, `da`, pass | Alive |

## Analysis

Under optimal play, White’s opening move at `ab` leads to ko. Every other first move allows Black to live.

## Optimal line

Black passes on move 2. White plays the approach move at `ca`. Move 6 restores the configuration after move 4 with cycle balances (0, 0). Black’s single pass gives the finite trace `+`. The ko trace is `(+-)∞`.

<ol class="move-sequence" role="list" data-line="KO-003">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-003.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/KO-003-optimal-1.svg" alt="1. White ab"><figcaption>1. White ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/KO-003-optimal-2.svg" alt="2. Black pass"><figcaption>2. Black pass</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/KO-003-optimal-3.svg" alt="3. White ca"><figcaption>3. White ca</figcaption></figure></li>
  <li data-ply="4"><figure class="board"><img src="../assets/KO-003-optimal-4.svg" alt="4. Black aa"><figcaption>4. Black aa</figcaption></figure></li>
  <li data-ply="5"><figure class="board"><img src="../assets/KO-003-optimal-5.svg" alt="5. White ab (threat used)"><figcaption>5. White ab (threat used)</figcaption></figure></li>
  <li data-ply="6"><figure class="board"><img src="../assets/KO-003-optimal-6.svg" alt="6. Black aa (threat used)"><figcaption>6. Black aa (threat used)<span>Ko</span></figcaption></figure></li>
</ol>

## Other lines

### Immediate recapture by Black (APP-A)

**Outcome** Ko (0, −1/2, 0, −1/4)

If Black retakes at `aa` on move 2, White retakes at `ab` and restores the configuration after move 1. Black spends the first threat, giving a ko mean of −1/2.

<ol class="move-sequence" role="list" data-line="APP-A">
  <li data-ply="0"><figure class="board"><img src="../assets/KO-003.svg" alt="0. Initial configuration"><figcaption>0. Initial configuration</figcaption></figure></li>
  <li data-ply="1"><figure class="board"><img src="../assets/APP-A-1.svg" alt="1. White ab"><figcaption>1. White ab</figcaption></figure></li>
  <li data-ply="2"><figure class="board"><img src="../assets/APP-A-2.svg" alt="2. Black aa (threat used)"><figcaption>2. Black aa (threat used)</figcaption></figure></li>
  <li data-ply="3"><figure class="board"><img src="../assets/APP-A-3.svg" alt="3. White ab (threat used)"><figcaption>3. White ab (threat used)<span>Ko</span></figcaption></figure></li>
</ol>
