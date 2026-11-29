# 6. Mathematical dependency graph

```mermaid
flowchart TD
  A["H001–H003. Coordinates, products, pair counts"] --> B["N004–N006. Fixed signs and saturation"]
  B --> C["N008–N009. Even lines and pencils"]
  A --> D["N014. Ordinary spoke injection"]
  C --> E["N015–N016. Nine and ten points"]
  D --> E
  A --> F["N019. Supporting edges"]
  H["H004. Finite polygon geometry"] --> F
  F --> G["N022–N024. Hull chords and unique center"]
  C --> I["Ordinary line through size 15"]
  G --> I
```

N017–N018 motivated N019; their numerical estimates are dispensable for its proof. The result up to fifteen only needs the existence of *one* even line from C, not the full pencil obstruction. N007, N010, N012–N013, N020–N021 and N025 do not supply premises for the final bounds.

## Formal dependency ledger

The mathematical source modules import explicit real, finite-set, ordered sum, distributivity and tactic modules. The command in Audit.lean reads the checked kernel declarations using Lean's own CollectAxioms traversal. The retained run artifact contains the sorted transitive constant names for every specified theorem. Implementation-level names include arithmetic typeclasses, the construction of the reals, generated recursors and the certificates produced by routine tactics.

| Substantive imported declaration | Statement and role | Provenance | Hidden dependency considerations |
|---|---|---|---|
| Finset.card_le_card_of_injective | An injection between the element subtypes of finite sets yields a cardinality inequality. Converts the witness injection into an ordinary spoke. | H003, N014 | Generic finite counting; uses choice/finite sets internally. No geometric content. |
| Finset.mem_filter | Membership in a filtered finite set is membership plus its predicate. Exposes the exact two cardinality classes. | H003, N014 | Decidability implemented classically for the predicates. |
| Classical.choose, Classical.choose_spec | Choose a third point off the base for each nonordinary spoke and use its specification. | H003, I001, N014 | Finite witness selection; implemented with standard classical choice. |
| Prod.ext, sub_eq_zero, mul_eq_zero | Recover point equality from coordinate equality, or a zero factor from a zero real product. | H001 | The real-number model brings many implementation dependencies; the paper reasoning is field algebra. |
| Finset.sum_lt_sum | Termwise nondecrease and a strict increase at one summand give strict growth of a finite sum. | H003, N006, N011 | Generic ordered finite-sum estimate. |
| Finset.mul_sum | Distribute a constant integer multiplier over a finite sum. | H003, N011 | Ordinary distributivity; module import repaired after a failed run. |
| mul_pos, sub_pos, mul_le_mul_of_nonneg_right, mul_lt_mul_of_pos_right, mul_le_mul_left | Ordered products, strictness and cancellation of a positive integer factor. | H001,H003,N006,N023 | Integer ordered-ring structure, no incidence estimates. |
| HistoricalMath.on_through, HistoricalMath.level_zero_on_spoke | Signed-area criterion and uniqueness on a line, derived in the project. | H001, N014 | Checked polynomial identities and the integral-domain property of real numbers. |
| ring, linear_combination, linarith | Tactics for polynomial normalization, explicit linear combinations of hypotheses, and routine linear arithmetic, respectively. | I001 | They elaborate kernel-checkable proofs. Their input contains the intended identities and inequalities. No search for geometric theorems or for equivalents of the target. |

## Scope of the audit

The machine traversal includes both types and proofs and follows the recursor/inductive conventions of Lean v4.19.0's CollectAxioms.collect. A second command prints conventional axiom reports. The check rejects every axiom outside propext, Classical.choice and Quot.sound. The checked closures are available verbatim in the verification artifact. The source-level review considered every geometric step and the named substantive imported lemmas. No one has individually classified every transitive constant for historical provenance. A declaration whose statement is the full target has not been proved, and therefore has no final-theorem proof closure.

## Continuation

| Result | Mathematical inputs | Formal or computational coverage |
|---|---|---|
| Short-chord obstruction and the sixteen-point case | H003–H004, N023–N029, N037. The order of endpoints bounds a finite point's number of concurrent chords. | The finite-sum and numerical obstruction are Lean declarations. The convex-polygon input is a paper proof. |
| Seventeen points | N027–N031. All fixed-direction matchings at equality are complete, and the four crossings and center determine the coordinate calculation. | Lean checks the singleton for the explicit thirteen finite points at every real parameter 0<t<1. The reduction from the original point set uses the paper proof. |
| Eighteen and the nineteen-point test | N026,N033–N034,N037–N041,N047. Circular vertex order determines all possible masks, and incidence/level partitions test the survivors. | Node.js finite exhaustive calculations in CI. The coverage and pruning proofs are in CONTINUATION.md. |
| Harmonic and quantitative base bounds | H003–H004,N019,N026,N036,N046,N048. Count eligible chords separately on both sides of each parallel direction. | Lean verifies the finite reciprocal-sum inequality and the algebraic combination of demand and supply. |
| Cubics and line covers | H001–H003,N006,N009,N023,N036,N042–N043. Restriction to a line and elementary root counting. | Paper. |
| Two-class count and defect | H003,N044–N045,N049. Partition pairs and monochromatic triples by their determined line. | Lean verifies the exact integer identity from the two pair totals. The geometric tally and defect estimate are on paper. |

The added Lean proofs use Finset.sum_le_sum, Finset.sum_sub_distrib, Finset.mul_sum and one_div_le_one_div_of_le for ordered finite sums, and the arithmetic normalization tactics ring, linarith and nlinarith. List.mem_cons and simplification expose the explicit coordinate list. No target theorem search or import was used. The integer and real-number infrastructure and standard axioms have the same status as in the first audit. The replacement of a two-dimensional geometry check by an integer mask or finite order is justified in the proof, independently of the interpreter used to execute the enumeration.

## Geometric pair counts and the twenty-one-point reduction

The line trace in PairCount.lean is the set of configuration points on the unique line through an unordered pair. The proofs use `Finset.powersetCard` and its cardinality, finite sums by fibers, the coordinate determinant, and elementary divisibility (H001,H003,N050). ColoredPairs.lean restricts these fibers to an arbitrary subset. Applying it to both classes and checking each possible color population proves the ordinary-line lower bound (N044,N045,N056). The rich-line cap at twenty and five-line cover use the paper §§6,12–13. Section 14 adds the missing hull edges to the short-diagonal budget (N055). Section 15 uses §§2–3, an invertible linear transformation and six explicit levels (N057). Lean checks separation of the six lines in the enclosing square.
