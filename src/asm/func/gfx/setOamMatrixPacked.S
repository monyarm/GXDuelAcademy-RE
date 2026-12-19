.file "setOamMatrixPacked.S"
.thumb
SetOamMatrixPacked:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =SysState
    movs	r3, #222
    lsl	r3, r3, #1
    add	r2, r2, r3
    ldr	r2, [r2, #0]
    mov	r8, r2
    ldr	r4, =sine_table
    movs	r3, #127
    add	r2, r1, #0
    and	r2, r3
    lsl	r2, r2, #1
    add	r2, r2, r4
    ldrh	r7, [r2, #0]
    add	r2, r1, #0
    add	r2, #32
    and	r2, r3
    lsl	r2, r2, #1
    add	r2, r2, r4
    ldrh	r5, [r2, #0]
    add	r2, r1, #0
    add	r2, #64
    and	r2, r3
    lsl	r2, r2, #1
    add	r2, r2, r4
    ldrh	r6, [r2, #0]
    lsr	r0, r0, #11
    add	r8, r0
    lsr	r1, r1, #12
    cmp	r1, #7
    bgt	.L_skip
    lsl	r0, r7, #16
    asr	r0, r0, #16
    add	r4, r1, #1
    add	r1, r4, #0
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r0, r5, #16
    asr	r0, r0, #16
    add	r1, r4, #0
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r0, r6, #16
    asr	r0, r0, #16
    add	r1, r4, #0
    bl	__divsi3
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r0, r7, #16
    asr	r0, r0, #16
    sub	r1, #8
    mul	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    lsl	r0, r5, #16
    asr	r0, r0, #16
    mul	r0, r1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    lsl	r0, r6, #16
    asr	r0, r0, #16
    mul	r0, r1
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    mov	r0, r8
    strh	r5, [r0, #6]
    strh	r7, [r0, #14]
    strh	r6, [r0, #22]
    strh	r5, [r0, #30]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
