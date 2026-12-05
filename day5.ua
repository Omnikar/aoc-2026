~ "gh: amatgil/steal-gift" ~ AoCGet

AoCGet 2026 5

PushButton ← ⊏>9999⟜⊟ ⊸⨬(
  +⊢⊙×₁₀
| ×⊢
| ⌊÷⊢
| ⍜⊙⊙°⋕⌝⊸regex∩°⋕°⊟
| ⋕°⋕₈◌
| ⌊÷₁₀◌
)

Parse ← ≡°□⍚⍡(
  0[⍩⋕]
| 1[⋕]⍩°$"*_"
| 2[⋕]⍩°$"/_"
| 3[∩⋕]⍩°$"_->_"
| 4[]⍩°"oct"
| 5[]⍩°"bksp"
) ⊜°◇$"[_]"⊸≠@\s

Part₁ ← /+◴/◇⊂⍚⌟₂(≡⌟₂(∧(◇PushButton∩⌞⊏)⊙⊓∩¤0)⧅⋅⋅1⊙°⊏)⇡4
Part₂ ← ⊓/+⋅◌⍥⊸₂(◴♭≡⌞₂(≡⌟◇PushButton)⤚⋅⊙∘)∞ [0]

⨬Part₁ Part₂ -₁⋕⊏₁ &args Parse
