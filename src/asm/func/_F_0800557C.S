.file "_F_0800557C.S"
.thumb
F_0800557C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    mov	r9, r1
    mov	sl, r2
    ldr	r2, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mov	r1, r8
    mul	r1, r0
    add	r1, r1, r2
    movs	r0, #128
    neg	r0, r0
    ldrb	r2, [r1, #27]
    and	r0, r2
    strb	r0, [r1, #27]
    movs	r1, #0
    cmp	r1, sl
    bge	.L_skip
.L_loop_2:
    movs	r6, #0
    lsl	r5, r1, #3
    mov	r2, r9
    add	r0, r5, r2
    ldr	r0, [r0, #4]
    add	r7, r1, #1
    cmp	r6, r0
    bge	.L_skip_2
.L_loop:
    mov	r0, r9
    add	r4, r5, r0
    ldrh	r0, [r4, #0]
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    beq	.L_skip_3
    mov	r0, r8
    bl	F_0800F9DC
.L_skip_3:
    add	r6, #1
    ldr	r0, [r4, #4]
    cmp	r6, r0
    blt	.L_loop
.L_skip_2:
    add	r1, r7, #0
    cmp	r1, sl
    blt	.L_loop_2
.L_skip:
    mov	r0, r8
    bl	F_08010270
    mov	r0, r8
    movs	r1, #8
    bl	F_08010060
    bl	JustReturnsToo
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
