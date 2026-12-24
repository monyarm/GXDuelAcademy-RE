.file "_F_080D5B88.S"
.thumb
F_080D5B88:
    push	{r4, r5, lr}
    movs	r2, #0
    movs	r1, #0
    ldr	r3, =ScreenWork
.L_loop:
    lsl	r2, r2, #4
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    add	r2, r0, r2
    add	r1, #1
    cmp	r1, #7
    ble	.L_loop
    add	r0, r2, #0
    movs	r1, #0
    bl	FindCardByPassword
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #0
    bne	.L_skip
    ldr	r0, =ScreenWork
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r5, =ScreenWork
    strh	r4, [r5, #10]
    movs	r0, #250
    lsl	r0, r0, #2
    str	r0, [r5, #12]
    add	r0, r4, #0
    bl	FindPasswordCost
    cmp	r0, #0
    blt	.L_skip_3
    ldr	r2, =password_costs
    lsl	r1, r0, #3
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #16]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r5, #16]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r0, r2, #4
    add	r0, r1, r0
    ldr	r0, [r0, #0]
    str	r0, [r5, #12]
.L_skip_3:
    ldr	r2, =SaveData
    sub	r1, r4, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, r0, r2
    ldrb	r0, [r0, #4]
    lsl	r0, r0, #29
    cmp	r0, #0
    blt	.L_skip_6
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r0, =ScreenWork
    movs	r1, #16
    neg	r1, r1
    ldrb	r2, [r0, #16]
    and	r1, r2
    movs	r2, #3
.L_skip_2:
    orr	r1, r2
    strb	r1, [r0, #16]
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
