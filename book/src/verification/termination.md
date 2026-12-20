# Mathematical properties

Every valid problem has the following properties.

- **Termination.** Every legal line reaches an outcome after finitely many moves, including lines that repeat a shape as in ko or [eternal life](../examples/chosei.md).
- **Unique value.** Optimal play determines a unique value. Several moves may attain it. In [seki](../examples/seki.md), Black `aa`, Black `bc` and a pass all give Alive.
- **Independence of representation.** Equivalent representations of a resource trace have the same [valuation](../spec/valuation.md). For example, `(+−)∞` and `+(−+)∞` both alternate positive and negative events starting with a positive event.

The [Lean proof index](https://github.com/gasin/tsumego-spec/tree/main/proofs) lists the corresponding theorems.
