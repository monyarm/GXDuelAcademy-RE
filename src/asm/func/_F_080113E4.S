.file "_F_080113E4.S"
.thumb
F_080113E4:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    mov	ip, r1
    movs	r6, #0
    movs	r1, #0
    ldr	r0, =PlayerDuelData
    mov	r9, r0
    ldr	r0, =TargetSelect - PlayerDuelData
    add	r0, r9
    mov	sl, r0
.L_loop_2:
    add	r7, r1, #1
    movs	r0, #11
    mul	r0, r1
    mov	r1, sl
    add	r4, r0, r1
    movs	r5, #10
.L_loop:
    ldrb	r3, [r4, #0]
    cmp	r3, #255
    beq	.L_skip
    movs	r1, #127
    and	r1, r3
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r3, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r9
    add	r0, #60
    ldrb	r0, [r0, #0]
    cmp	r0, r8
    bne	.L_skip
    mov	r1, ip
    add	r0, r1, r6
    strb	r3, [r0, #0]
    add	r6, #1
.L_skip:
    add	r4, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r1, r7, #0
    cmp	r1, #1
    ble	.L_loop_2
    add	r0, r6, #0
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
