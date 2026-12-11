# Experimental!
~ "gh: amatgil/steal-gift" ~ AoCGet

AoCGet 2026 11

┌─╴Instr
  |Add {S X}
  |Cmp {S C I}

  Parse ← |1 ⍡(
    Cmp1˜⊓⋕Parse⍩°$"_ if acc < _"
  | Cmp¯1¯˜⊓⋕Parse⍩°$"_ if acc > _"
  | Add1⋕⍩°$"acc = acc + _"
  | Add¯1⋕⍩°$"acc = _ - acc"
  )
└─╴

Parse ← ⊜(□Instr.Parse)⊸≠@\n

Run ← |2 Instr!⍡Cmp!⟜(˜⌞⨬◌Run I|<C|⊸×⍩S)Add!⟜(+X|×S)

Part₁ ← ∧◇Run⊙2026

MergeRanges ← (
  ∩⌞⊏⊸⍏♭⊙(⍥¯°⊏▽2)∩⌞⊏⊸⍏
  ∩⌞▽◡⋅≠₀⊕⊓⊢/+⊸⊛
  ◫₂⊃≡⊢(⊣⊢)≡⊟⊙\+
)

AddToRanges ← Instr.Add!⟜(+X|⍥(+₁≡⇌)=¯1⟜×S)

RunOnRanges ← (
  ⍡⍩AddToRanges Instr.Cmp!⟜↓(
    ⟜(+=¯1⟜×S|C)
    ⤚(↯∞_2⍆⊂⟜⊂⊙♭)
    ⤚(⊃/=⊢⊚≡/+=)
    ⨬⊃+₁(∪⌞∘⬚1▽+₁°⊚)⟜(⬚1▽¬°⊚)
  | °(-⊸¬)S
  | ⍜⊙⨬↘↙AddToRanges I
  )
  MergeRanges
)

Part₂ ← (
  ⊙⊓[¯∞_∞] [1]
  ∧◇RunOnRanges
  /+▽×⊓⌞≤>2026°≡⊟
)

⨬Part₁ Part₂ -₁⋕⊏₁ &args Parse
