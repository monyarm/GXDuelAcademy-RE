.file "addRotatedOamEntry.S"
.thumb
AddRotatedOamEntry:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    mov	r8, r4
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    str	r2, [sp, #0]
    lsl	r1, r0, #16
    lsr	r7, r1, #16
    lsr	r6, r0, #16
    movs	r0, #255
    lsl	r0, r0, #8
    mov	ip, r0
    mov	r1, ip
    and	r1, r4
    mov	ip, r1
    lsl	r0, r4, #8
    ldr	r2, =0xFFFFFE00
    add	r1, r2, #0
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    lsr	r5, r3, #16
    mov	sl, r5
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r1, =SysState
    movs	r2, #222
    lsl	r2, r2, #1
    add	r0, r1, r2
    ldr	r2, [r0, #0]
    movs	r5, #128
    lsl	r5, r5, #3
    add	r0, r2, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #128
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    add	r5, #1
    add	r0, r2, r5
    ldrb	r0, [r0, #0]
    cmp	r0, #32
    bne	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =0x00004040
    cmp	r4, r0
    beq	.L_skip_4
    cmp	r4, r0
    bgt	.L_skip_5
    cmp	r4, #128
    beq	.L_skip_6
    cmp	r4, #128
    bgt	.L_skip_7
    cmp	r4, #0
    beq	.L_skip_8
    cmp	r4, #64
    beq	.L_skip_9
    b	.L_skip_10
    .ltorg
.L_skip_7:
    cmp	r4, #192
    beq	.L_skip_11
    movs	r0, #128
    lsl	r0, r0, #7
    cmp	r4, r0
    beq	.L_skip_12
    b	.L_skip_10
.L_skip_5:
    movs	r0, #128
    lsl	r0, r0, #8
    cmp	r4, r0
    beq	.L_skip_13
    cmp	r4, r0
    bgt	.L_skip_14
    movs	r0, #129
    lsl	r0, r0, #7
    cmp	r4, r0
    beq	.L_skip_15
    add	r0, #64
    cmp	r4, r0
    beq	.L_skip_16
    b	.L_skip_10
.L_skip_14:
    ldr	r0, =0x00008080
    cmp	r4, r0
    beq	.L_skip_17
    cmp	r4, r0
    bgt	.L_skip_18
    sub	r0, #64
    cmp	r4, r0
    beq	.L_skip_19
    b	.L_skip_10
    .ltorg
.L_skip_18:
    ldr	r0, =0x000080C0
    cmp	r8, r0
    beq	.L_skip_20
    b	.L_skip_10
    .ltorg
.L_skip_8:
    sub	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r0, r6, #4
    b	.L_skip_21
.L_skip_13:
    sub	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_19:
    sub	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_12:
    add	r0, r7, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r0, r6, #4
    b	.L_skip_21
.L_skip_9:
    add	r0, r7, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_17:
    add	r0, r7, #0
    sub	r0, #8
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_4:
    add	r0, r7, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    sub	r0, r6, #4
    b	.L_skip_21
.L_skip_15:
    add	r0, r7, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #8
    b	.L_skip_21
.L_skip_6:
    add	r0, r7, #0
    sub	r0, #16
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_20:
    add	r0, r7, #0
    sub	r0, #16
    b	.L_skip_22
.L_skip_16:
    add	r0, r7, #0
    sub	r0, #32
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #16
    b	.L_skip_21
.L_skip_11:
    add	r0, r7, #0
    sub	r0, #32
.L_skip_22:
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    add	r0, r6, #0
    sub	r0, #32
.L_skip_21:
    lsl	r0, r0, #16
    lsr	r6, r0, #16
.L_skip_10:
    movs	r0, #222
    lsl	r0, r0, #1
    add	r5, r1, r0
    ldr	r1, [r5, #0]
    movs	r2, #128
    lsl	r2, r2, #3
    mov	r8, r2
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #3
    add	r2, r2, r1
    movs	r0, #255
    and	r6, r0
    mov	r0, ip
    orr	r0, r6
    mov	ip, r0
    movs	r1, #192
    lsl	r1, r1, #2
    add	r0, r1, #0
    mov	r1, ip
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =0x000001FF
    and	r7, r0
    mov	r0, r9
    orr	r7, r0
    ldr	r0, [r5, #0]
    ldr	r4, =0x00000401
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #9
    orr	r7, r0
    strh	r7, [r2, #2]
    mov	r1, sp
    ldrh	r1, [r1, #0]
    strh	r1, [r2, #4]
    ldr	r0, [r5, #0]
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    mov	r1, sl
    add	r2, r3, #0
    bl	SetOamAffineRotScale
    ldr	r0, [r5, #0]
    add	r0, r8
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
    .ltorg
