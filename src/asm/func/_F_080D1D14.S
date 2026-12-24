.file "_F_080D1D14.S"
.thumb
F_080D1D14:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	sl, r0
    lsl	r1, r1, #16
    lsr	r7, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r8, r2
    movs	r0, #0
    str	r0, [sp, #0]
    cmp	r2, #0
    beq	.L_skip
    movs	r0, #43
    mul	r0, r7
    mov	r1, r8
    bl	__divsi3
    str	r0, [sp, #0]
.L_skip:
    neg	r0, r7
    orr	r0, r7
    lsr	r6, r0, #31
    cmp	r6, sl
    bge	.L_skip_2
.L_loop:
    movs	r0, #4
    sub	r0, r0, r6
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r0, r5, #1
    ldr	r1, =UnkRam_0203CD66
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    cmp	r2, #5
    beq	.L_skip_3
    lsl	r4, r5, #4
    lsl	r0, r7, #4
    mov	r1, r8
    str	r2, [sp, #4]
    bl	__divsi3
    add	r4, r4, r0
    lsl	r4, r4, #1
    ldr	r3, =sine_table
    add	r4, r4, r3
    movs	r1, #0
    ldrsh	r0, [r4, r1]
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #224
    lsl	r0, r0, #7
    sub	r0, r0, r1
    asr	r0, r0, #8
    sub	r0, #56
    mov	r9, r0
    movs	r0, #43
    mul	r0, r5
    add	r0, #14
    ldr	r3, [sp, #0]
    add	r0, r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r3, r9
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    ldr	r2, [sp, #4]
    bl	DrawOpenedPackCard
.L_skip_3:
    add	r6, #1
    cmp	r6, sl
    blt	.L_loop
.L_skip_2:
    cmp	r7, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r5, #186
    ldr	r4, =sine_table
    lsl	r0, r7, #4
    mov	r1, r8
    bl	__divsi3
    add	r0, #64
    lsl	r0, r0, #1
    add	r0, r0, r4
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #224
    lsl	r0, r0, #7
    sub	r0, r0, r1
    asr	r0, r0, #8
    sub	r0, #56
    mov	r9, r0
    ldr	r0, =PackOpening
    ldr	r2, =0x0000173E
    add	r6, r0, r2
    ldrh	r3, [r6, #0]
    cmp	r3, #5
    beq	.L_skip_5
    mov	r1, r8
    lsr	r0, r1, #2
    cmp	r7, r0
    bcs	.L_skip_6
    add	r0, r7, #0
    mul	r0, r7
    lsl	r0, r0, #17
    lsr	r0, r0, #7
    bl	__divsi3
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    mov	r3, r9
    lsl	r1, r3, #16
    lsr	r1, r1, #16
    ldrh	r2, [r6, #0]
    movs	r0, #186
    add	r3, r4, #0
    bl	DrawPackCard
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    mov	r0, r8
    lsr	r1, r0, #1
    add	r0, r1, #0
    cmp	r7, r0
    bcs	.L_skip_7
    sub	r0, r1, r7
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    mul	r0, r4
    lsl	r0, r0, #17
    lsr	r0, r0, #8
    mov	r1, r8
    bl	__divsi3
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, =0xFFFFFF00
    add	r1, r4, r2
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r1, r4, #0
    bl	__divsi3
    sub	r0, r5, r0
    mov	r3, r9
    lsl	r1, r3, #16
    orr	r0, r1
    ldr	r2, =0x0000080A
    movs	r1, #128
    lsl	r1, r1, #17
    orr	r4, r1
    movs	r1, #192
    add	r3, r4, #0
    bl	AddScaledOamEntry
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    sub	r0, r7, r0
    lsl	r0, r0, #18
    lsr	r0, r0, #7
    mov	r1, r8
    bl	__divsi3
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    ldr	r2, =0xFFFFFF00
    add	r1, r4, r2
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r1, r4, #0
    bl	__divsi3
    sub	r5, r5, r0
    mov	r3, r9
    lsl	r0, r3, #16
    orr	r5, r0
    ldr	r2, =0x0000080A
    lsl	r0, r4, #16
    orr	r4, r0
    add	r0, r5, #0
    movs	r1, #192
    add	r3, r4, #0
    bl	AddScaledOamEntry
.L_skip_5:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
