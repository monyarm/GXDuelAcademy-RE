.file "_F_080510E8.S"
.thumb
F_080510E8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    add	r4, r1, #0
    add	r0, r4, #0
    bl	F_08051088
    add	r1, r0, #0
    movs	r7, #0
    cmp	r1, #0
    blt	.L_skip
    ldr	r0, =upkeep_costs
    lsl	r1, r1, #2
    add	r5, r1, r0
    ldrb	r2, [r5, #1]
    lsr	r0, r2, #6
    mov	r8, r1
    cmp	r0, #1
    beq	.L_skip_2
    cmp	r0, #1
    bgt	.L_skip_3
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r0, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    ldr	r1, =PlayerDuelData
    ldr	r0, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldrh	r5, [r5, #2]
    cmp	r0, r5
    bls	.L_skip_5
.L_skip:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    lsl	r3, r4, #16
    lsr	r3, r3, #16
    add	r0, r6, #0
    add	r1, r4, #0
    movs	r2, #3
    bl	F_08010FA4
    ldrh	r5, [r5, #2]
    cmp	r0, r5
    ble	.L_skip_5
    b	.L_skip
.L_skip_6:
    ldr	r0, =table_17D621C + 0x148
    mov	ip, r0
    ldr	r5, =PlayerDuelData
    movs	r0, #11
    add	r1, r6, #0
    mul	r1, r0
    ldr	r2, =TargetSelect - PlayerDuelData
    add	r0, r5, r2
    add	r3, r1, r0
    movs	r4, #9
.L_loop:
    ldrb	r2, [r3, #0]
    cmp	r2, #255
    beq	.L_skip_7
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_7
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r5
    add	r0, #59
    ldrb	r0, [r0, #0]
    add	r7, r0, r7
.L_skip_7:
    add	r3, #1
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    mov	r0, ip
    add	r1, r7, #0
    bl	Adds4RegistersInStackAndReturns
    bl	JustReturnsToo
    ldr	r0, =upkeep_costs
    add	r0, r8
    ldrh	r0, [r0, #2]
    cmp	r7, r0
    bge	.L_skip
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
