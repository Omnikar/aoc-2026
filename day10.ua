~ "gh: amatgil/steal-gift" ~ AoCGet

AoCGet 2026 10

Parse ← ⍚(⊜(⋉".#S@")⊸≠@\n)°/$"_\n\n_"
BFS   ← ⌵⊙◌⍥(⊸⍜⊡↧⊃(♭₂⊞+A₂⊚=)⊙+₁)∞⊙0˜⊏[∞ ¯∞ 0 ∞]
Part₁ ← /×≡◇(/+⊡⊚=3⟜BFS)
Part₂ ← /×-₁≡◇(
  ⧻⊢path(≡⌟⍜⊙-×=∞⤚(⤚⊡⊞+A₂)|=0/↥⊡|/↥⊡)⊚=3⟜BFS
)

⨬Part₁ Part₂ -₁⋕⊏₁ &args Parse
