# 5. Game value and optimal moves · v2

A settled state has value V equal to its outcome and no optimal moves. Otherwise let v(m) be the value after legal move m.

<div class="math-display">
\[
V=\begin{cases}\min_m v(m)&amp;A\\\max_m v(m)&amp;D\end{cases}
\]
</div>

**Optimal moves** are all moves attaining V.

<div class="math-display">
\[
M^*=\{m\mid v(m)=V\}
\]
</div>

## Black to move, White to defend

<div class="case">
<figure class="board"><img src="../assets/CAP-001.svg" alt="Only Black ab is optimal"></figure>
<div>
<h3>One optimal move</h3>
<p>Black ab → Dead<br>Black pass → Alive</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../assets/EXT-001.svg" alt="Alive at the start"></figure>
<div>
<h3>No moves</h3>
<p>An external liberty settles the position as Alive before play.</p>
</div>
</div>

<div class="case">
<figure class="board"><img src="../assets/SEKI-001.svg" alt="Black aa, bc and pass all work"></figure>
<div>
<h3>Three optimal moves</h3>
<p>Black aa, bc or pass → Alive.<br>Black cannot kill. All three moves tie.</p>
</div>
</div>

Line length and search effort do not affect the value. [Formal definitions](formal-model.md#11-solution)
