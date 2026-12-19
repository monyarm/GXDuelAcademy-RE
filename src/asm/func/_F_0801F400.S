.file "_F_0801F400.S"
.thumb
F_0801F400:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #8
    movs	r2, #0
    ldr	r0, =PlayerDuelData
    mov	ip, r0
    mov	r8, sp
    ldr	r1, =TargetSelect - PlayerDuelData
    add	r1, ip
    mov	r9, r1
    movs	r7, #127
.L_loop_2:
    lsl	r1, r2, #2
    add	r1, r8
    movs	r0, #0
    str	r0, [r1, #0]
    add	r6, r2, #1
    add	r4, r1, #0
    movs	r0, #11
    mul	r0, r2
    mov	r1, r9
    add	r3, r0, r1
    movs	r5, #4
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip
    add	r0, r2, #0
    and	r0, r7
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #7
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r2
    add	r1, r1, r0
    mov	r0, ip
    add	r0, #40
    add	r1, r1, r0
    ldr	r0, [r4, #0]
    ldr	r1, [r1, #0]
    add	r0, r0, r1
    str	r0, [r4, #0]
.L_skip:
    add	r3, #1
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r2, r6, #0
    cmp	r2, #1
    ble	.L_loop_2
    ldr	r0, [sp, #0]
    ldr	r1, [sp, #4]
    sub	r0, r0, r1
    add	sp, #8
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
