.file "_F_080C4838.S"
.thumb
F_080C4838:
    .hword 0xB510   @ push<und>	{r4, lr}
    .hword 0xB082   @ sub<und>	sp, #8
    .hword 0x4C11   @ ldr<und>	r4, [pc, #68]	@ (0x80c4884)
    movs	r0, #144
    lsl	r0, r0, #1
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_ui_2
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #0
    movs	r3, #13
    bl	CardPileBackgroundLoad
    movs	r0, #144
    str	r0, [sp, #0]
    ldr	r0, =scene_pda_ui_3
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #2
    movs	r2, #15
    movs	r3, #14
    bl	CardPileBackgroundLoad
    ldr	r0, =VRAM + 0x1800
    movs	r1, #8
    str	r1, [sp, #0]
    ldr	r1, =scene_pda_ui_1
    str	r1, [sp, #4]
    movs	r1, #0
    movs	r2, #0
    movs	r3, #15
    bl	CardPileBackgroundLoad
    add	sp, #8
    pop	{r4}
    pop	{r0}
    bx	r0
    lsr	r0, r0, #32
    lsl	r0, r0, #24
    .ltorg
