.file "_F_0801D17C.S"
.thumb
F_0801D17C:
    push	{r4, r5, r6, lr}
    ldr	r2, =UnkRam_020214E0
    ldrh	r0, [r2, #0]
    lsr	r6, r0, #15
    ldrh	r0, [r2, #4]
    lsl	r3, r0, #16
    ldrh	r0, [r2, #2]
    orr	r3, r0
    ldr	r0, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r6
    add	r5, r1, r0
    ldr	r1, [r5, #0]
    cmp	r3, r1
    bls	.L_skip
    add	r3, r1, #0
.L_skip:
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r2, r0
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    movs	r0, #31
    add	r1, r3, #0
    bl	F_0800A37C
    ldrb	r2, [r4, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    b	.L_return
.L_skip_3:
    sub	r0, r1, r3
    str	r0, [r5, #0]
    add	r0, r6, #0
    add	r1, r3, #0
    bl	F_0801F3B4
.L_skip_4:
    bl	F_08009EC0
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
