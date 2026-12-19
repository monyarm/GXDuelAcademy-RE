.file "_F_0801F1F4.S"
.thumb
F_0801F1F4:
    push	{r4, r5, r6, r7, lr}
    ldr	r2, =UnkRam_020214E0
    ldrh	r1, [r2, #2]
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #23
    movs	r6, #127
    and	r6, r1
    add	r7, r2, #0
    cmp	r6, #4
    bgt	.L_skip
    ldr	r1, =0x0000090D
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    cmp	r0, #0
    bne	.L_skip
    ldrh	r0, [r7, #4]
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r5, #0
    mul	r2, r0
    add	r2, r2, r4
    sub	r0, #30
    add	r2, r2, r0
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #27
    movs	r0, #1
    lsl	r0, r6
    orr	r1, r0
    movs	r0, #31
    and	r1, r0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r4, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r2, r5, #0
    mul	r2, r0
    add	r2, r2, r4
    ldr	r1, =0x00002AEA
    add	r2, r2, r1
    ldrb	r3, [r2, #0]
    lsl	r1, r3, #27
    lsr	r1, r1, #27
    movs	r0, #1
    lsl	r0, r6
    bic	r1, r0
.L_skip_3:
    movs	r0, #32
    neg	r0, r0
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #11
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip
    ldrh	r0, [r7, #4]
    lsl	r1, r0, #16
    ldrh	r2, [r7, #2]
    orr	r1, r2
    movs	r0, #8
    bl	F_0800A37C
    ldr	r0, =0x0000090D
    add	r3, r7, r0
    ldrb	r2, [r3, #0]
    lsl	r1, r2, #25
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    movs	r0, #128
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_return
    .ltorg
.L_skip:
    movs	r2, #145
    lsl	r2, r2, #4
    add	r1, r7, r2
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
