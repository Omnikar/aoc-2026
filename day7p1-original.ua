# Experimental!
~ "gh: amatgil/steal-gift" ~ AoCGet

AoCGet 2026 7

┌─╴Instr
  |At {V X Y}
  |From {V X Y P}
  |Betw {V P Q}
  |Ext {V P Q}

  Parse ← ⍡(
    At⊙∩⋕⍩°$"_ is at _,_"
  | From⊙∩⋕⍩°$"_ is _,_ from _"
  | Betw⍩°$"_ is between _ and _"
  )

  V ← °□⊏1
  Deps ← ⍡(
    {⍩From.P}
  | ⍩Betw!⊃{P|Q}
  | {})
└─╴

ToposortStep ← ⍥(
  ⊓˜∩⊂˜⊂⊸⊃⊙⊙(
    ⊢
    ⟜˜⋉⊙⊸⍚Instr.V
    ⊙⟜(◇Instr.Deps⊏)
  )⋅⋅↘₁
)¬⊸˜∊◡⋅⋅⊢

Thing ← insert□Instr!⊃V⍡(
  ⍩At!⊃[X|Y]
| +⊙⊸get⍩From!⊃⊃[X|Y](□P)
| ÷₂/+⊸get⍩Betw!⊃{P|Q}
| ÷₂⍜-×₂°⊟⊸get⍩Ext!⊃{P|Q}
)˜◇⊙∘⊙°⊂

ExtInstr ← Instr!⍡(
  {From ⍩From!⊃(P|¯X|¯Y|V)}
| ⍩⊃{
    Ext Betw!⊃(Q|P|V)
  | Ext Betw!⊃(P|Q|V)}
| {})

⊜(□Instr.Parse)⊸≠@\n

˜⊂/◇⊂⊸⍚ExtInstr

X ← "SHOVEL"

{} [] {X}
⍢ToposortStep(±⋅⋅⧻)
⇌⋅∪⊏
map{}°△0_2
⊙◌⍢Thing(±⋅⧻)
get□X
