.file "_F_0808EF0C.S"
.thumb
F_0808EF0C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    add	r6, r1, #0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    movs	r0, #0
    mov	r8, r0
    mov	sl, r0
    cmp	r6, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r5, =DuelState
    ldrb	r4, [r5, #14]
    cmp	r4, #1
    beq	.L_skip_3
    cmp	r4, #1
    bgt	.L_skip_4
    cmp	r4, #0
    beq	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r4, #2
    beq	.L_skip_6
    b	.L_skip_2
.L_skip_5:
    ldr	r0, =OBJ_VRAM + 0x3800
    ldr	r1, =ui_duel_lp_digits
    movs	r2, #26
    movs	r3, #2
    bl	F_080E3D74
    add	r5, r6, #0
.L_loop:
    add	r0, r5, #0
    movs	r1, #10
    bl	F_080F2574
    add	r5, r0, #0
    movs	r1, #1
    add	r8, r1
    cmp	r5, #0
    bne	.L_loop
    ldr	r4, =DuelFieldState
    mov	r0, r8
    add	r0, #1
    strh	r0, [r4, #14]
    add	r0, r7, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	F_0808EE60
    strh	r5, [r4, #6]
    b	.L_skip_7
    .ltorg
.L_skip_3:
    add	r0, r7, #0
    add	r1, r6, #0
    mov	r2, r9
    bl	F_0808EE60
    ldr	r3, =DuelFieldState
    ldrh	r2, [r3, #6]
    add	r2, #1
    strh	r2, [r3, #6]
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r1, r1, #30
    movs	r0, #5
    sub	r0, r0, r1
    lsl	r4, r0
    cmp	r2, r4
    bgt	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    ldrb	r0, [r5, #14]
    add	r0, #1
    strb	r0, [r5, #14]
    mov	r0, sl
    strh	r0, [r3, #6]
    strh	r0, [r3, #10]
    strh	r0, [r3, #12]
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    ldr	r1, =BaseMemoryAddr
    ldrb	r1, [r1, #0]
    lsl	r2, r1, #27
    lsr	r2, r2, #30
    movs	r1, #4
    sub	r1, r1, r2
    bl	F_080F24A4
    cmp	r0, #0
    bne	.L_skip_10
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_11
    movs	r0, #15
    bl	F_080E6D88
    b	.L_skip_12
    .ltorg
.L_skip_11:
    movs	r0, #14
    bl	F_080E6D88
.L_skip_12:
    movs	r1, #1
    mov	sl, r1
.L_skip_10:
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #12]
    lsl	r4, r1, #16
    ldrh	r0, [r0, #10]
    orr	r4, r0
    sub	r5, r6, r4
    cmp	r4, r6
    bls	.L_skip_13
    movs	r5, #0
.L_skip_13:
    mov	r0, sl
    cmp	r0, #0
    beq	.L_skip_14
    movs	r1, #1
    ldr	r0, =PlayerDuelData
    mov	r8, r0
    cmp	r1, r5
    bcs	.L_skip_15
.L_loop_2:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r1, r0, #1
    cmp	r1, r5
    bcc	.L_loop_2
.L_skip_15:
    add	r0, r1, #0
    movs	r1, #10
    bl	F_080F2574
    add	r1, r0, #0
    cmp	r1, #9
    bhi	.L_skip_16
    movs	r1, #10
.L_skip_16:
    add	r4, r4, r1
    mov	r1, r9
    cmp	r1, #0
    beq	.L_skip_17
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r8
    ldr	r1, [r0, #0]
    add	r1, r1, r4
    add	r0, r7, #0
    bl	F_08099BD0
    b	.L_skip_14
    .ltorg
.L_skip_17:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r7
    add	r0, r8
    ldr	r0, [r0, #0]
    cmp	r4, r0
    bls	.L_skip_18
    add	r0, r7, #0
    movs	r1, #0
    bl	F_08099BD0
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    sub	r1, r0, r4
    add	r0, r7, #0
    bl	F_08099BD0
.L_skip_14:
    sub	r5, r6, r4
    cmp	r4, r6
    bls	.L_skip_19
    movs	r5, #0
.L_skip_19:
    add	r0, r7, #0
    add	r1, r5, #0
    mov	r2, r9
    bl	F_0808EE60
    ldr	r1, =DuelFieldState
    strh	r4, [r1, #10]
    lsr	r0, r4, #16
    strh	r0, [r1, #12]
    cmp	r5, #0
    bne	.L_skip_9
    strh	r5, [r1, #10]
    strh	r5, [r1, #12]
.L_skip_7:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
.L_skip_9:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
