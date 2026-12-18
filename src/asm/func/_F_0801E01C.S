.file "_F_0801E01C.S"
.thumb
F_0801E01C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =UnkRam_020214E0
    ldrh	r1, [r0, #0]
    lsr	r5, r1, #15
    ldrh	r1, [r0, #4]
    mov	r9, r0
    cmp	r1, #0
    beq	.L_skip
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r0, r1, r2
    ldr	r4, =0x00002AA8
    add	r3, r0, r4
    ldrh	r7, [r3, #0]
    lsl	r0, r7, #18
    lsr	r0, r0, #25
    cmp	r0, #63
    ble	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    add	r0, r0, r1
    add	r4, #2
    add	r1, r2, r4
    add	r0, r0, r1
    mov	r7, r9
    ldrh	r1, [r7, #2]
    strb	r1, [r0, #0]
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFC07F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    add	r0, r1, r4
    ldr	r3, =0x00002AA8
    add	r2, r0, r3
    ldrh	r7, [r2, #0]
    lsl	r0, r7, #18
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_3
    mov	sl, r9
    add	r3, r2, #0
    add	r7, r4, #0
    ldr	r0, =0x00002AAA
    add	r0, r0, r7
    mov	ip, r0
    movs	r2, #145
    lsl	r2, r2, #4
    add	r2, r9
    mov	r8, r2
    add	r1, ip
.L_loop_2:
    ldrb	r0, [r1, #0]
    mov	r4, sl
    ldrb	r4, [r4, #2]
    cmp	r0, r4
    bne	.L_skip_4
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #18
    lsr	r1, r1, #25
    sub	r1, #1
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #7
    ldr	r0, =0xFFFFC07F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    add	r4, r6, #0
    lsl	r0, r0, #18
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_5
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r1, r5, #0
    mul	r1, r0
    ldr	r2, =UnkRam_02024CFA
    add	r0, r1, r7
    ldr	r7, =0x00002AA8
    add	r5, r0, r7
    mov	r3, ip
    add	r0, r1, r3
    add	r3, r6, r0
    add	r2, #1
    add	r1, r1, r2
    add	r1, r6, r1
.L_loop:
    ldrb	r0, [r1, #0]
    strb	r0, [r3, #0]
    add	r3, #1
    add	r1, #1
    add	r4, #1
    ldrh	r7, [r5, #0]
    lsl	r0, r7, #18
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip_5:
    movs	r0, #33
    neg	r0, r0
    mov	r1, r8
    ldrb	r1, [r1, #0]
    and	r0, r1
    mov	r2, r8
    strb	r0, [r2, #0]
    b	.L_return
    .ltorg
.L_skip_4:
    add	r1, #1
    add	r6, #1
    ldrh	r4, [r3, #0]
    lsl	r0, r4, #18
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r1, #145
    lsl	r1, r1, #4
    add	r1, r9
    movs	r0, #33
    neg	r0, r0
    ldrb	r7, [r1, #0]
    and	r0, r7
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
