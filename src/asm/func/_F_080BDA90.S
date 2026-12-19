.file "_F_080BDA90.S"
.thumb
F_080BDA90:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    movs	r6, #0
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r1, r1, r0
    mov	r8, r1
    ldr	r2, =0x00004C08
    add	r7, r0, r2
.L_loop:
    ldrb	r0, [r7, #0]
    lsr	r5, r0, #1
    add	r0, r6, #0
    bl	F_080BE260
    cmp	r0, #0
    beq	.L_skip
    add	r0, r6, #0
    bl	F_080BDD4C
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #3
    beq	.L_skip_2
    cmp	r4, #3
    bgt	.L_skip_3
    cmp	r4, #2
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r4, #4
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_2:
    mov	r1, r8
    ldr	r0, [r1, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bne	.L_skip
    b	.L_skip_5
.L_skip_4:
    mov	r2, r8
    ldr	r0, [r2, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    bne	.L_skip
.L_skip_5:
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    lsl	r0, r6, #4
    add	r0, r0, r1
    ldrh	r4, [r0, #12]
    cmp	r4, r5
    bhi	.L_skip_6
    sub	r1, r5, r4
    lsl	r1, r1, #1
    movs	r0, #1
    ldrb	r2, [r7, #0]
    and	r0, r2
    orr	r0, r1
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r0, #1
    ldrb	r1, [r7, #0]
    and	r0, r1
.L_skip_7:
    strb	r0, [r7, #0]
.L_skip:
    add	r7, #4
    add	r6, #1
    cmp	r6, #47
    ble	.L_loop
    ldr	r5, =BaseMemoryAddr
    ldr	r2, =WeekDay - BaseMemoryAddr
    add	r4, r5, r2
    ldr	r0, [r4, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #1
    bne	.L_return
    movs	r6, #0
    mov	r9, r4
    ldr	r0, =0x00004C08
    add	r0, r0, r5
    mov	r8, r0
    movs	r7, #0
.L_loop_2:
    mov	r1, r9
    ldr	r0, [r1, #0]
    movs	r1, #7
    bl	__udivsi3
    add	r0, #1
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    add	r1, r7, r1
    ldrh	r1, [r1, #10]
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    cmp	r6, #25
    bgt	.L_skip_8
    cmp	r6, #23
    blt	.L_skip_8
    add	r0, r6, #0
    sub	r0, #22
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r4, #0
.L_skip_9:
    add	r0, r6, #0
    bl	F_080BE260
    cmp	r0, #0
    beq	.L_skip_10
    cmp	r5, r4
    bne	.L_skip_10
    mov	r0, r8
    ldrb	r2, [r0, #0]
    lsr	r1, r2, #1
    ldr	r0, =shop_pack_dorothy_s_gift_dir + 0x28
    add	r0, r7, r0
    ldrh	r0, [r0, #8]
    add	r1, r0, r1
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    cmp	r5, #99
    bls	.L_skip_11
    movs	r5, #99
.L_skip_11:
    lsl	r1, r5, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    mov	r1, r8
    strb	r0, [r1, #0]
.L_skip_10:
    movs	r2, #4
    add	r8, r2
    add	r7, #16
    add	r6, #1
    cmp	r6, #47
    ble	.L_loop_2
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    cmp	r0, #47
    bhi	.L_skip_12
    cmp	r2, #4
    bhi	.L_skip_12
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    lsl	r0, r0, #4
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r0, r2, #3
    add	r0, r0, r1
    ldrh	r0, [r0, #4]
    b	.L_return_2
    .ltorg
.L_skip_12:
    movs	r0, #0
.L_return_2:
    bx	lr
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r3, #0
    cmp	r0, #47
    bls	.L_skip_13
    movs	r0, #0
    b	.L_return_3
.L_skip_13:
    lsl	r0, r0, #4
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r2, #4
.L_loop_3:
    ldr	r0, [r1, #4]
    add	r0, r3, r0
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r1, #8
    sub	r2, #1
    cmp	r2, #0
    bge	.L_loop_3
    add	r0, r3, #0
.L_return_3:
    bx	lr
    .ltorg
