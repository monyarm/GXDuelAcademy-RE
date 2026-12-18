.file "_F_080724B0.S"
.thumb
F_080724B0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #12
    mov	r8, r0
    add	r7, r1, #0
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r2, r8
    mul	r2, r0
    add	r0, r2, #0
    add	r0, r0, r1
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    movs	r5, #40
    sub	r5, r5, r0
    lsl	r4, r5, #2
    add	r4, r4, r5
    lsl	r0, r4, #1
    str	r0, [sp, #0]
    movs	r1, #60
    bl	F_080F240C
    add	r6, r0, #0
    str	r6, [sp, #0]
    lsl	r4, r4, #2
    str	r4, [sp, #4]
    add	r0, r4, #0
    movs	r1, #60
    bl	F_080F240C
    str	r0, [sp, #4]
    sub	r5, r5, r6
    sub	r5, r5, r0
    str	r5, [sp, #8]
    movs	r4, #0
.L_loop_2:
    lsl	r0, r4, #2
    mov	r2, sp
    add	r1, r2, r0
    ldr	r1, [r1, #0]
    add	r5, r0, #0
    add	r6, r4, #1
    cmp	r1, #0
    ble	.L_skip
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop:
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r0
    add	r0, r1, #0
    add	r0, r9
    ldrb	r0, [r0, #27]
    lsl	r0, r0, #25
    lsr	r0, r0, #25
    cmp	r0, #39
    bhi	.L_skip_2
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
    bne	.L_skip_2
    ldr	r1, [r7, #40]
    ldr	r2, [r7, #44]
    movs	r0, #4
    b	.L_skip_6
.L_skip_3:
    ldr	r1, [r7, #24]
    ldr	r2, [r7, #28]
    movs	r0, #6
.L_skip_6:
    bl	F_08072250
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r0, r8
    bl	F_0800F9DC
    b	.L_skip_2
.L_skip_5:
    ldr	r1, [r7, #32]
    ldr	r2, [r7, #36]
    movs	r0, #8
    bl	F_08072250
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r0, r8
    bl	F_0800F9DC
.L_skip_2:
    mov	r2, sp
    add	r1, r2, r5
    ldr	r0, [r1, #0]
    sub	r0, #1
    str	r0, [r1, #0]
    cmp	r0, #0
    bgt	.L_loop
.L_skip:
    add	r4, r6, #0
    cmp	r4, #2
    ble	.L_loop_2
    add	sp, #12
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
