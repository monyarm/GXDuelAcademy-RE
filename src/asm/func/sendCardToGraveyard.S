.file "sendCardToGraveyard.S"
.thumb
SendCardToGraveyard:
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    cmp	r5, #255
    beq	.L_skip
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
    add	r1, #48
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #27
    cmp	r0, #21
    beq	.L_skip_2
    cmp	r0, #22
    bne	.L_skip
    movs	r1, #128
    lsl	r1, r1, #5
    add	r0, r1, #0
    orr	r4, r0
    b	.L_skip
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r2, #128
    lsl	r2, r2, #6
    add	r0, r2, #0
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip:
    add	r0, r6, #0
    bl	F_08015D88
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_return
    ldr	r1, =UnkRam_020214E0
    ldr	r0, =UnkRam_02022244 - UnkRam_020214E0
    add	r3, r1, r0
    ldr	r2, =0x00000964
    add	r0, r1, r2
    ldrb	r2, [r3, #0]
    add	r0, r2, r0
    strb	r6, [r0, #0]
    ldrb	r6, [r3, #0]
    lsl	r0, r6, #1
    ldr	r6, =0x00000B64
    add	r2, r1, r6
    add	r0, r0, r2
    strh	r4, [r0, #0]
    ldr	r0, =0x00000A64
    add	r1, r1, r0
    ldrb	r2, [r3, #0]
    add	r1, r2, r1
    strb	r5, [r1, #0]
    ldrb	r0, [r3, #0]
    add	r0, #1
    strb	r0, [r3, #0]
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
