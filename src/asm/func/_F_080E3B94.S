.file "_F_080E3B94.S"
.thumb
F_080E3B94:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    mov	r9, r2
    mov	sl, r3
    lsl	r2, r0, #16
    lsr	r3, r2, #16
    lsr	r4, r0, #16
    lsr	r0, r1, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    str	r2, [sp, #0]
    movs	r7, #255
    lsl	r7, r7, #8
    and	r7, r2
    lsl	r0, r2, #8
    ldr	r5, =0xFFFFFE00
    add	r1, r5, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	ip, r0
    ldr	r1, =SysState
    movs	r5, #222
    lsl	r5, r5, #1
    add	r0, r1, r5
    ldr	r6, [r0, #0]
    movs	r5, #128
    lsl	r5, r5, #3
    add	r0, r6, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    add	r5, #1
    add	r0, r6, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #32
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =0x00004040
    cmp	r2, r0
    beq	.L_skip_4
    cmp	r2, r0
    bgt	.L_skip_5
    cmp	r2, #128
    beq	.L_skip_6
    cmp	r2, #128
    bgt	.L_skip_7
    cmp	r2, #0
    beq	.L_skip_8
    cmp	r2, #64
    beq	.L_skip_9
    b	.L_skip_10
    .ltorg
.L_skip_7:
    cmp	r2, #192
    beq	.L_skip_11
    movs	r0, #128
    lsl	r0, r0, #7
    cmp	r2, r0
    beq	.L_skip_12
    b	.L_skip_10
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #8
    cmp	r2, r0
    beq	.L_skip_13
    cmp	r2, r0
    bgt	.L_skip_14
    movs	r0, #129
    lsl	r0, r0, #7
    cmp	r2, r0
    beq	.L_skip_15
    add	r0, #64
    cmp	r2, r0
    beq	.L_skip_16
    b	.L_skip_10
.L_skip_14:
    ldr	r0, =0x00008080
    cmp	r2, r0
    beq	.L_skip_17
    cmp	r2, r0
    bgt	.L_skip_18
    sub	r0, #64
    cmp	r2, r0
    beq	.L_skip_19
    b	.L_skip_10
    .ltorg
.L_skip_18:
    ldr	r0, =0x000080C0
    ldr	r2, [sp, #0]
    cmp	r2, r0
    beq	.L_skip_20
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    sub	r0, r3, #4
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    sub	r0, r4, #4
    b	.L_skip_21
.L_skip_13:
    sub	r0, r3, #4
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_19:
    sub	r0, r3, #4
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_12:
    add	r0, r3, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    sub	r0, r4, #4
    b	.L_skip_21
.L_skip_9:
    add	r0, r3, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_17:
    add	r0, r3, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_4:
    add	r0, r3, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    sub	r0, r4, #4
    b	.L_skip_21
.L_skip_15:
    add	r0, r3, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_6:
    add	r0, r3, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_20:
    add	r0, r3, #0
    sub	r0, #16
    b	.L_skip_22
.L_skip_16:
    add	r0, r3, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_11:
    add	r0, r3, #0
    sub	r0, #32
.L_skip_22:
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    add	r0, r4, #0
    sub	r0, #32
.L_skip_21:
    lsl	r0, r0, #16
    lsr	r4, r0, #16
.L_skip_10:
    movs	r0, #222
    lsl	r0, r0, #1
    add	r5, r1, r0
    ldr	r1, [r5, #0]
    movs	r6, #128
    lsl	r6, r6, #3
    add	r0, r1, r6
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #3
    add	r2, r2, r1
    movs	r0, #255
    and	r4, r0
    orr	r7, r4
    movs	r1, #192
    lsl	r1, r1, #2
    add	r0, r1, #0
    orr	r7, r0
    strh	r7, [r2, #0]
    ldr	r0, =0x000001FF
    and	r3, r0
    mov	r0, ip
    orr	r3, r0
    ldr	r0, [r5, #0]
    ldr	r4, =0x00000401
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #9
    orr	r3, r0
    strh	r3, [r2, #2]
    mov	r1, r8
    strh	r1, [r2, #4]
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    mov	r1, r9
    mov	r2, sl
    bl	F_080E2DCC
    ldr	r0, [r5, #0]
    add	r0, r0, r6
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
.L_skip_2:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
