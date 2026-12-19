.file "_F_0801C80C.S"
.thumb
F_0801C80C:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r6, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
.L_loop_3:
    add	r2, r6, #1
    mov	r8, r2
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r9
    add	r4, r1, r0
    movs	r5, #10
.L_loop:
    ldrb	r0, [r4, #0]
    bl	F_0800E2E4
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    movs	r5, #0
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    add	r3, r6, #0
    mul	r3, r0
    mov	r0, r9
    add	r1, r3, r0
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    bge	.L_skip
    ldr	r7, =PlayerDuelData
    add	r6, r3, #0
    add	r4, r6, r7
.L_loop_2:
    add	r0, r5, r6
    ldr	r2, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    bl	F_0800E2E4
    add	r5, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r5, r0
    blt	.L_loop_2
.L_skip:
    mov	r6, r8
    cmp	r6, #1
    ble	.L_loop_3
    bl	F_080301C8
    ldr	r1, =UnkRam_020214E0
    movs	r0, #145
    lsl	r0, r0, #4
    add	r1, r1, r0
    movs	r0, #33
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
