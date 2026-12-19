.file "conditionFinalDestiny.S"
.thumb
ConditionFinalDestiny:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    mov	ip, r0
    movs	r6, #0
    movs	r4, #0
    ldr	r7, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #31
    lsr	r0, r3, #31
    ldr	r5, =PLAYER_DUEL_DATA_SIZE
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r6, r0
    bge	.L_skip
    ldr	r1, =UnkRam_02024A74 - PlayerDuelData
    add	r1, r1, r7
    mov	r8, r1
    mov	r2, ip
    ldrh	r2, [r2, #0]
    lsl	r2, r2, #23
    mov	ip, r2
.L_loop:
    lsr	r0, r3, #31
    mul	r0, r5
    add	r0, r4, r0
    add	r0, r8
    mov	r2, ip
    lsr	r1, r2, #24
    ldrb	r0, [r0, #0]
    cmp	r0, r1
    beq	.L_skip_2
    add	r6, #1
.L_skip_2:
    add	r4, #1
    lsr	r0, r3, #31
    add	r1, r0, #0
    mul	r1, r5
    add	r1, r1, r7
    ldrb	r0, [r1, #27]
    lsr	r2, r0, #7
    movs	r0, #63
    ldrb	r1, [r1, #28]
    and	r0, r1
    lsl	r0, r0, #1
    orr	r0, r2
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    cmp	r6, #4
    ble	.L_skip_3
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
