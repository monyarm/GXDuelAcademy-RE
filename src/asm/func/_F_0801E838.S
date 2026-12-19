.file "_F_0801E838.S"
.thumb
F_0801E838:
    push	{r4, r5, r6, lr}
    ldr	r6, =UnkRam_020214E0
    ldrb	r1, [r6, #2]
    ldr	r4, =PlayerDuelData
    movs	r5, #127
    add	r0, r1, #0
    and	r0, r5
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r3, #128
    and	r1, r3
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldr	r4, [r2, #48]
    lsl	r4, r4, #12
    lsr	r0, r4, #24
    add	r1, r5, #0
    and	r1, r0
    ldrh	r2, [r2, #50]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    and	r5, r0
    add	r1, r1, r5
    lsr	r4, r4, #24
    and	r3, r4
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    movs	r0, #11
    mul	r0, r3
    add	r1, r1, r0
    movs	r2, #1
    lsl	r2, r1
    ldrh	r0, [r6, #4]
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #128
    lsl	r0, r0, #15
    orr	r2, r0
.L_skip:
    ldr	r0, =UnkRam_02021DED - UnkRam_020214E0
    add	r4, r6, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #25
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #3
    add	r1, r2, #0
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r6, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
