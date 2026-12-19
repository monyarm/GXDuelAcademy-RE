.file "setOamAffineRotScale.S"
.thumb
SetOamAffineRotScale:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r3, =SysState
    movs	r4, #222
    lsl	r4, r4, #1
    add	r3, r3, r4
    ldr	r3, [r3, #0]
    mov	r8, r3
    ldr	r6, =sine_table
    movs	r4, #127
    add	r3, r2, #0
    and	r3, r4
    lsl	r3, r3, #1
    add	r3, r3, r6
    movs	r7, #0
    ldrsh	r5, [r3, r7]
    add	r3, r2, #0
    add	r3, #32
    and	r3, r4
    lsl	r3, r3, #1
    add	r3, r3, r6
    movs	r7, #0
    ldrsh	r3, [r3, r7]
    add	r2, #64
    and	r2, r4
    lsl	r2, r2, #1
    add	r2, r2, r6
    movs	r4, #0
    ldrsh	r2, [r2, r4]
    lsr	r0, r0, #11
    add	r8, r0
    mul	r5, r1
    mul	r3, r1
    mul	r2, r1
    asr	r5, r5, #8
    asr	r3, r3, #8
    asr	r2, r2, #8
    mov	r7, r8
    strh	r3, [r7, #6]
    strh	r5, [r7, #14]
    strh	r2, [r7, #22]
    strh	r3, [r7, #30]
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
