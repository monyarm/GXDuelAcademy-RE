.file "_F_080D99E0.S"
.thumb
F_080D99E0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r7, r2, #16
    ldr	r0, =VRAM + 0x8DC
    mov	ip, r0
    ldr	r2, =ShopState
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    cmp	r3, #2
    bne	.L_skip
    movs	r3, #0
.L_skip:
    movs	r5, #0
    cmp	r3, #1
    beq	.L_skip_2
    cmp	r3, #1
    bgt	.L_skip_3
    cmp	r3, #0
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r3, #2
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    sub	r0, r6, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bhi	.L_skip_7
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r5, #4
    cmp	r0, #0
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_7:
    add	r1, r2, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r6, #1
    beq	.L_skip_10
    cmp	r6, #6
    bne	.L_skip_8
.L_skip_10:
    movs	r5, #4
    b	.L_skip_8
.L_skip_2:
    add	r0, r2, #0
    add	r0, #216
    ldrb	r0, [r0, #0]
    and	r3, r0
    cmp	r3, #0
    beq	.L_skip_9
    movs	r5, #48
    b	.L_skip_11
.L_skip_9:
    movs	r5, #8
.L_skip_8:
    movs	r4, #24
    b	.L_skip_5
.L_skip_6:
    movs	r5, #48
    sub	r0, r6, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #3
    bhi	.L_skip_11
    movs	r5, #52
.L_skip_11:
    movs	r4, #72
.L_skip_5:
    add	r0, r7, #0
    sub	r0, #10
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #5
    bhi	.L_skip_12
    add	r0, r4, #0
    add	r0, #8
    b	.L_skip_13
.L_skip_12:
    sub	r0, r7, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #9
    bhi	.L_skip_14
    add	r0, r4, #4
.L_skip_13:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_14:
    movs	r0, #0
    ldr	r1, =UnkRam_0203B5B8
    mov	r8, r1
    movs	r1, #175
    lsl	r1, r1, #1
    add	r7, r1, #0
.L_loop_2:
    add	r6, r0, #1
    movs	r3, #3
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldrb	r0, [r0, #0]
    add	r0, #9
    lsl	r0, r0, #12
    add	r1, r5, r7
    orr	r0, r1
    mov	r1, ip
    strh	r0, [r1, #0]
    mov	r2, ip
    add	r2, #128
    mov	r1, r8
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    add	r0, #9
    lsl	r0, r0, #12
    add	r1, r4, r7
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #2
    add	ip, r0
    add	r0, r5, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    movs	r1, #56
    add	ip, r1
    add	r0, r5, #0
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r0, r4, #0
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r6, #0
    cmp	r0, #1
    ble	.L_loop_2
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
