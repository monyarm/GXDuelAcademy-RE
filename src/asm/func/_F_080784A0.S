.file "_F_080784A0.S"
.thumb
F_080784A0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r6, =PlayerDuelData
    ldr	r0, =DuelState
    mov	r8, r0
    ldr	r0, [r0, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    movs	r2, #127
    mov	r9, r2
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    movs	r5, #128
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r7, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r1, [r1, #48]
    lsl	r1, r1, #12
    lsr	r1, r1, #24
    add	r0, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #23
    ldr	r1, =0x00005668
    add	r0, r6, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    add	r0, r2, #0
    movs	r1, #19
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    mov	r2, r8
    ldr	r0, [r2, #28]
    lsl	r3, r0, #15
    lsr	r1, r3, #24
    mov	r0, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #24
    add	r0, r5, #0
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r1, r6
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    cmp	r0, #0
    bge	.L_skip_3
    add	r1, r2, #0
    add	r0, r4, #0
    movs	r2, #0
    bl	F_0801A2BC
    b	.L_skip_4
    .ltorg
.L_skip_3:
    lsr	r1, r3, #24
    add	r0, r4, #0
    movs	r2, #1
    movs	r3, #0
    bl	F_0801A36C
.L_skip_4:
    movs	r2, #60
    cmp	r4, #0
    beq	.L_skip_5
    ldr	r2, =0x0000803C
.L_skip_5:
    ldr	r0, =DuelState
    ldr	r1, [r0, #28]
    lsl	r1, r1, #15
    lsr	r1, r1, #24
    add	r0, r2, #0
    movs	r2, #19
    bl	DrawDialogueNumber
.L_skip_2:
    ldr	r2, =PlayerDuelData
    ldr	r0, =0x00005668
    add	r2, r2, r0
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r2, [pc, #24]
    add	r1, r6, r2
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    ldrsb	r1, [r5, r1]
    .hword 0x0000   @ pad to 4-byte boundary
