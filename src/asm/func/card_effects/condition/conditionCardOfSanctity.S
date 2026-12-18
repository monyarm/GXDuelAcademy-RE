.file "conditionCardOfSanctity.S"
.thumb
ConditionCardOfSanctity:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    bl	ConditionCanDraw
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_loop:
    movs	r0, #1
    b	.L_return
.L_skip:
    movs	r5, #0
    ldr	r3, =PlayerDuelData
    ldrb	r4, [r6, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mov	ip, r1
    mov	r1, ip
    mul	r1, r0
    add	r1, r1, r3
    ldrb	r7, [r1, #27]
    lsr	r2, r7, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    add	r7, r3, #0
    mov	r8, r4
    cmp	r5, r0
    bge	.L_skip_3
    mov	r0, r8
    lsl	r3, r0, #31
    mov	r4, ip
    ldr	r1, =0x00002824
    add	r1, r1, r7
    mov	r9, r1
    ldrh	r2, [r6, #0]
    lsl	r2, r2, #23
    mov	ip, r2
.L_loop_2:
    lsr	r0, r3, #31
    mul	r0, r4
    add	r0, r5, r0
    add	r0, r9
    mov	r2, ip
    lsr	r1, r2, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_loop
    add	r5, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r4
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r5, #0
    mov	r1, r8
    lsl	r4, r1, #31
    ldr	r3, =TargetSelect
    movs	r2, #11
.L_loop_3:
    lsr	r0, r4, #31
    mul	r0, r2
    add	r0, r5, r0
    add	r0, r0, r3
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_4
    ldrh	r7, [r6, #0]
    lsl	r0, r7, #23
    lsr	r0, r0, #24
    cmp	r1, r0
    beq	.L_skip_4
    movs	r0, #127
    and	r1, r0
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bhi	.L_loop
.L_skip_4:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_3
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
