.file "_F_080DA6AC.S"
.thumb
F_080DA6AC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r4, =UnkRam_02019E60
    ldrh	r5, [r4, #8]
    add	r0, r5, #0
    movs	r1, #12
    bl	F_080F2574
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    movs	r0, #1
    and	r0, r1
    add	r6, r4, #0
    cmp	r0, #0
    bne	.L_skip
    ldr	r7, =scene_card_rotation_back
    ldrb	r0, [r6, #2]
    cmp	r0, #2
    bne	.L_skip_2
    add	r0, r5, #0
    movs	r1, #12
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #11
    bne	.L_skip_2
    movs	r0, #2
    ldrb	r1, [r6, #5]
    orr	r0, r1
    strb	r0, [r6, #5]
    b	.L_skip_2
    .ltorg
.L_skip:
    ldrb	r4, [r6, #5]
    movs	r0, #2
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r7, =scene_card_rotation_winged_kuriboh
    add	r0, r5, #0
    movs	r1, #12
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #11
    bne	.L_skip_2
    movs	r0, #4
    orr	r0, r4
    strb	r0, [r6, #5]
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r4, =card_rotation_table
    lsr	r0, r1, #1
    movs	r1, #70
    bl	F_080F24A4
    add	r1, r6, #0
    add	r1, #17
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r7, [r0, #0]
.L_skip_2:
    ldrh	r0, [r6, #8]
    movs	r1, #12
    bl	FastModulo
    lsl	r0, r0, #16
    lsr	r0, r0, #14
    add	r0, r0, r7
    ldr	r3, [r0, #0]
    movs	r0, #240
    lsl	r0, r0, #5
    str	r0, [sp, #0]
    movs	r0, #0
    movs	r1, #16
    movs	r2, #1
    bl	F_080DA51C
    ldrh	r0, [r6, #8]
    add	r0, #1
    strh	r0, [r6, #8]
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
