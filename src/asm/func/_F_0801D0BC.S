.file "_F_0801D0BC.S"
.thumb
F_0801D0BC:
    push	{r4, r5, lr}
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =UnkRam_020214E0
    ldrh	r1, [r0, #0]
    lsr	r4, r1, #15
    ldrh	r1, [r0, #4]
    lsl	r3, r1, #16
    ldrh	r1, [r0, #2]
    orr	r3, r1
    ldr	r1, =UnkRam_02021DED - UnkRam_020214E0
    add	r5, r0, r1
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #25
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #31
    add	r1, r3, #0
    bl	F_0800A37C
    ldrb	r2, [r5, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_return
.L_skip_2:
    cmp	r2, #0
    beq	.L_skip_4
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r4, #0
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, [r1, #0]
    add	r0, r0, r3
    str	r0, [r1, #0]
    add	r0, r4, #0
    add	r1, r3, #0
    bl	F_0801F3B4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =PlayerDuelData
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r4
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    cmp	r0, r3
    bls	.L_skip_6
    sub	r0, r0, r3
    str	r0, [r1, #0]
    b	.L_skip_7
    .ltorg
.L_skip_6:
    str	r2, [r1, #0]
.L_skip_7:
    movs	r0, #1
    sub	r0, r0, r4
    add	r1, r3, #0
    bl	F_0801F3B4
.L_skip_5:
    bl	F_08009EC0
.L_skip_3:
    ldr	r1, =UnkRam_020214E0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
