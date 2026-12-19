.file "_F_0801F164.S"
.thumb
F_0801F164:
    push	{lr}
    ldr	r1, =UnkRam_020214E0
    ldr	r2, =UnkRam_02021DED - UnkRam_020214E0
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip
    ldrh	r2, [r1, #2]
    cmp	r2, #255
    beq	.L_skip_2
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r1, r0, #17
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r1, #0
.L_skip_3:
    movs	r0, #32
    bl	F_0800A37C
    ldr	r2, =UnkRam_020214E0
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r1, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
