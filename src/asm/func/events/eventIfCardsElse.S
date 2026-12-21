.file "eventIfCardsElse.S"
.thumb
@ Event opcode 61: jumps to the first or second script based on the card-filter check.
EventIfCardsElse:
    push	{r4, r5, lr}
    sub	sp, #4
    ldrh	r5, [r0, #0]
    ldrh	r4, [r0, #2]
    ldr	r1, =0x0000018F
    movs	r0, #0
    str	r0, [sp, #0]
    movs	r2, #0
    movs	r3, #0
    bl	F_080ABBF8
    cmp	r0, #0
    beq	.L_skip
    cmp	r5, #0
    beq	.L_skip_2
    add	r0, r5, #0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r4, #0
    beq	.L_skip_2
    add	r0, r4, #0
.L_skip_3:
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_2:
    movs	r0, #1
    add	sp, #4
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
