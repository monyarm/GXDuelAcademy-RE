.file "_F_080B97B4.S"
.thumb
F_080B97B4:
    push	{lr}
    sub	sp, #8
    ldr	r1, =CardListData
    ldr	r2, =0x0000E189
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r0, #4
    bne	.L_skip
    movs	r0, #5
    bl	F_080B96E8
    b	.L_skip_2
    .ltorg
.L_skip:
    cmp	r0, #5
    beq	.L_skip_2
    ldr	r0, =CardListScreen
    ldr	r2, =CardListScreen_unk_180C_0
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #28
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    cmp	r0, #3
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_5:
    movs	r0, #0
    bl	F_080B96E8
    b	.L_skip_6
.L_skip_3:
    ldr	r2, =CardListData_unk_E188_0
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_9
    movs	r0, #2
    bl	F_080B96E8
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #1
    bl	F_080B96E8
    b	.L_skip_6
.L_skip_7:
    movs	r0, #3
    bl	F_080B96E8
    b	.L_skip_6
.L_skip_8:
    movs	r0, #4
    bl	F_080B96E8
.L_skip_6:
    ldr	r0, =CardListScreen + 0x800
    movs	r1, #70
    str	r1, [sp, #0]
    ldr	r1, =scene_deck_part_marks
    str	r1, [sp, #4]
    movs	r1, #2
    movs	r2, #0
    movs	r3, #5
    bl	CardPileBackgroundLoad
.L_skip_2:
    add	sp, #8
    pop	{r0}
    bx	r0
    .ltorg
