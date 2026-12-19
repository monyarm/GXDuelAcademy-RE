.file "_F_0801C9B0.S"
.thumb
F_0801C9B0:
    push	{r4, r5, lr}
    ldr	r1, =UnkRam_020214E0
    ldrh	r0, [r1, #0]
    lsr	r4, r0, #15
    add	r2, r4, #0
    ldr	r3, =UnkRam_02021DED - UnkRam_020214E0
    add	r5, r1, r3
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #25
    lsr	r0, r0, #25
    add	r3, r1, #0
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #10
    beq	.L_skip_5
    b	.L_skip_4
.L_skip_3:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r4
    add	r0, r0, r1
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =0x0000090C
    add	r2, r3, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFC07FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r2, =0x0000090E
    add	r1, r3, r2
    ldr	r0, =0xFFFFE03F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =0x0000090F
    add	r1, r3, r0
    movs	r0, #31
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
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
    add	r0, r4, #0
    movs	r1, #12
    bl	F_08010060
    add	r1, r4, #4
    movs	r0, #0
    bl	F_0800A3E0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =PlayerDuelData
    ldr	r0, =UnkRam_0202787E - PlayerDuelData
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    add	r0, r2, #0
    bl	F_08027140
    movs	r0, #128
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #10
    orr	r0, r1
    strb	r0, [r5, #0]
    b	.L_return
    .ltorg
.L_skip_6:
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r3, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_7
.L_skip_5:
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x0000034D
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bge	.L_return
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r3, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r3, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_7:
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
