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
