.file "_F_080D7978.S"
.thumb
F_080D7978:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r5, r2, #16
    lsr	r2, r5, #16
    mov	sl, r2
    lsl	r3, r3, #16
    lsr	r7, r3, #16
    sub	r0, #26
    mov	r9, r0
    sub	r1, #44
    mov	r8, r1
    cmp	r7, #100
    beq	.L_skip
    movs	r0, #100
    sub	r0, r0, r7
    lsl	r4, r0, #1
    add	r4, r4, r0
    lsl	r0, r4, #2
    neg	r0, r0
    movs	r1, #200
    bl	__divsi3
    mov	r3, r9
    add	r6, r3, r0
    lsl	r4, r4, #3
    add	r0, r4, #0
    movs	r1, #200
    bl	__divsi3
    add	r0, r8
    lsl	r0, r0, #16
    orr	r6, r0
    movs	r4, #1
    mov	r0, sl
    and	r4, r0
    lsl	r4, r4, #4
    lsr	r1, r5, #17
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    lsr	r0, r0, #11
    add	r4, r4, r0
    movs	r1, #128
    lsl	r1, r1, #1
    add	r4, r4, r1
    asr	r4, r4, #1
    movs	r0, #128
    lsl	r0, r0, #4
    orr	r4, r0
    movs	r0, #200
    lsl	r0, r0, #7
    add	r1, r7, #0
    bl	__divsi3
    add	r3, r0, #0
    lsl	r3, r3, #16
    add	r0, r6, #0
    movs	r1, #192
    add	r2, r4, #0
    bl	AddRotatedOamEntry8bpp
    b	.L_skip_2
.L_skip:
    mov	r2, r8
    lsl	r0, r2, #16
    mov	r3, r9
    orr	r0, r3
    movs	r2, #1
    mov	r1, sl
    and	r2, r1
    lsl	r2, r2, #4
    lsr	r3, r5, #17
    lsl	r1, r3, #1
    add	r1, r1, r3
    lsl	r1, r1, #18
    lsr	r1, r1, #11
    add	r2, r2, r1
    movs	r3, #128
    lsl	r3, r3, #1
    add	r2, r2, r3
    asr	r2, r2, #1
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #192
    bl	AddOamEntry8bpp
.L_skip_2:
    lsl	r0, r7, #6
    movs	r1, #100
    bl	__divsi3
    add	r8, r0
    cmp	r7, #100
    beq	.L_skip_3
    movs	r4, #100
    sub	r4, r4, r7
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #2
    neg	r0, r0
    movs	r1, #200
    bl	__divsi3
    mov	r1, r9
    add	r6, r1, r0
    lsl	r0, r4, #3
    sub	r0, r0, r4
    lsl	r0, r0, #3
    movs	r1, #200
    bl	__divsi3
    add	r0, r8
    lsl	r0, r0, #16
    orr	r6, r0
    ldr	r5, =0x000040C0
    movs	r4, #1
    mov	r2, sl
    and	r4, r2
    lsl	r4, r4, #4
    lsr	r1, r2, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #18
    lsr	r0, r0, #11
    add	r4, r4, r0
    movs	r3, #128
    lsl	r3, r3, #2
    add	r4, r4, r3
    asr	r4, r4, #1
    movs	r0, #128
    lsl	r0, r0, #4
    orr	r4, r0
    movs	r0, #200
    lsl	r0, r0, #7
    add	r1, r7, #0
    bl	__divsi3
    add	r3, r0, #0
    lsl	r3, r3, #16
    add	r0, r6, #0
    add	r1, r5, #0
    add	r2, r4, #0
    bl	AddRotatedOamEntry8bpp
    b	.L_return
    .ltorg
.L_skip_3:
    mov	r1, r8
    lsl	r0, r1, #16
    mov	r2, r9
    orr	r2, r0
    mov	r9, r2
    ldr	r1, =0x000040C0
    movs	r2, #1
    mov	r3, sl
    and	r2, r3
    lsl	r2, r2, #4
    lsr	r3, r3, #1
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #18
    lsr	r0, r0, #11
    add	r2, r2, r0
    movs	r0, #128
    lsl	r0, r0, #2
    add	r2, r2, r0
    asr	r2, r2, #1
    movs	r3, #128
    lsl	r3, r3, #4
    add	r0, r3, #0
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r0, r9
    bl	AddOamEntry8bpp
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
