.file "_F_080B87C0.S"
.thumb
F_080B87C0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    movs	r0, #2
    mov	ip, r0
    ldr	r2, =CardListData
    ldr	r1, =0x0000E189
    add	r0, r2, r1
    movs	r1, #120
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #8
    beq	.L_skip
    cmp	r1, #24
    bne	.L_return
.L_skip:
    ldr	r5, =2 * CARD_LIST_HALF_SIZE
    add	r0, r2, r5
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #11
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #8
    cmp	r0, r1
    bne	.L_skip_2
    movs	r3, #0
    ldr	r0, =CardListScreen + 0x1000
    mov	r8, r0
    movs	r1, #9
    mov	r9, r1
    mov	sl, r8
.L_loop_3:
    movs	r2, #0
    mov	r5, r9
    sub	r0, r5, r3
    lsl	r4, r3, #5
    mov	r6, ip
    add	r6, #1
    add	r7, r3, #1
    cmp	r2, r0
    bge	.L_skip_3
    add	r1, r0, #0
    lsl	r0, r3, #6
    add	r0, sl
    add	r2, r1, #0
.L_loop:
    mov	r5, ip
    strh	r5, [r0, #0]
    add	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop
    add	r2, r1, #0
.L_skip_3:
    add	r0, r4, r2
    lsl	r0, r0, #1
    add	r0, r8
    movs	r1, #4
    strh	r1, [r0, #0]
    add	r2, #1
    cmp	r2, #29
    bgt	.L_skip_4
    movs	r4, #0
    lsl	r1, r2, #1
    lsl	r0, r3, #6
    add	r0, sl
    add	r0, r1, r0
.L_loop_2:
    strh	r4, [r0, #0]
    add	r0, #2
    add	r2, #1
    cmp	r2, #29
    ble	.L_loop_2
.L_skip_4:
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    mov	ip, r0
    add	r3, r7, #0
    cmp	r3, #1
    ble	.L_loop_3
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r3, #0
    ldr	r0, =CardListScreen + 0x1000
    mov	r9, r0
    mov	r8, r9
    ldr	r1, =0x00000404
    mov	sl, r1
.L_loop_6:
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #8
    lsl	r4, r3, #5
    mov	r6, ip
    add	r6, #1
    add	r7, r3, #1
    cmp	r2, r1
    bge	.L_skip_5
    movs	r5, #0
    lsl	r0, r3, #6
    add	r0, r8
    add	r2, r3, #0
    add	r2, #8
.L_loop_4:
    strh	r5, [r0, #0]
    add	r0, #2
    sub	r2, #1
    cmp	r2, #0
    bne	.L_loop_4
    add	r2, r1, #0
.L_skip_5:
    add	r0, r4, r2
    lsl	r0, r0, #1
    add	r0, r9
    mov	r5, sl
    strh	r5, [r0, #0]
    add	r2, #1
    cmp	r2, #29
    bgt	.L_skip_6
    lsl	r1, r2, #1
    lsl	r0, r3, #6
    add	r0, r8
    add	r0, r1, r0
.L_loop_5:
    mov	r1, ip
    strh	r1, [r0, #0]
    add	r0, #2
    add	r2, #1
    cmp	r2, #29
    ble	.L_loop_5
.L_skip_6:
    lsl	r0, r6, #16
    lsr	r0, r0, #16
    mov	ip, r0
    add	r3, r7, #0
    cmp	r3, #1
    ble	.L_loop_6
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
