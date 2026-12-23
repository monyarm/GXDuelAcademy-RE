.file "shopGreetings.S"
.thumb
ShopGreetings:
    push	{r4, lr}
    ldr	r1, =ShopState
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r0, =text_501
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =SaveData
    ldr	r1, =WeekDay - SaveData
    add	r4, r0, r1
    movs	r0, #0
    movs	r1, #10
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #0
    movs	r1, #11
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #1
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #2
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #3
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #4
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #5
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    beq	.L_skip_3
    movs	r0, #1
    movs	r1, #6
    bl	GetFourthFriday
    sub	r0, #3
    ldr	r1, [r4, #0]
    cmp	r1, r0
    bne	.L_skip_4
.L_skip_3:
    ldr	r0, =text_514
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =text_500
.L_skip_2:
    movs	r1, #1
    movs	r2, #1
    bl	ShopDialogueShow
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
