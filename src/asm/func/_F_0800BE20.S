.file "_F_0800BE20.S"
.thumb
F_0800BE20:
    push	{r4, r5, r6, r7, lr}
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r7, =DuelState
    movs	r2, #7
    and	r2, r5
    ldr	r1, =0x0000042B
    add	r3, r7, r1
    lsl	r2, r2, #5
    movs	r4, #31
    add	r1, r4, #0
    ldrb	r6, [r3, #0]
    and	r1, r6
    orr	r1, r2
    strb	r1, [r3, #0]
    lsr	r0, r0, #19
    ldr	r1, =DuelState_unk_42C_0
    add	r6, r7, r1
    and	r0, r4
    movs	r1, #32
    neg	r1, r1
    ldrb	r2, [r6, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r6, #0]
    cmp	r5, #255
    beq	.L_return
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #20
    lsr	r2, r2, #15
    ldr	r0, [r6, #0]
    ldr	r1, =~DuelState_unk_42C_5_MASK
    and	r0, r1
    orr	r0, r2
    str	r0, [r6, #0]
    add	r0, r5, #0
    bl	F_0800F6E0
    movs	r3, #134
    lsl	r3, r3, #3
    add	r1, r7, r3
    str	r0, [r1, #0]
    ldr	r6, =DuelState_unk_434_0
    add	r2, r7, r6
    movs	r0, #16
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =0xFFFFF01F
    ldrh	r3, [r2, #0]
    and	r0, r3
    strh	r0, [r2, #0]
    ldr	r0, [r2, #0]
    ldr	r1, =~DuelState_unk_434_12_MASK
    and	r0, r1
    str	r0, [r2, #0]
    movs	r1, #16
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r6, [r2, #0]
    and	r0, r6
    strb	r0, [r2, #0]
    ldrb	r0, [r7, #0]
    and	r1, r0
    movs	r0, #4
    orr	r1, r0
    strb	r1, [r7, #0]
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
