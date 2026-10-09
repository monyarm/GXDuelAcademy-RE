.file "_F_08035718.S"
.thumb
    push	{lr}
    add	r1, r0, #0
    ldr	r0, [r1, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #26
    cmp	r0, #13
    bne	.L_skip
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    movs	r0, #1
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r3, =PlayerDuelData
    ldrh	r0, [r0, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #59
    ldrb	r1, [r1, #0]
    cmp	r1, #1
    bhi	.L_skip_2
    movs	r0, #0
    b	.L_return_2
    .ltorg
.L_skip_2:
    movs	r0, #1
.L_return_2:
    bx	lr
