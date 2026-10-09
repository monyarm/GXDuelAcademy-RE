.file "_F_08015980.S"
.thumb
    add	sp, #64
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    movs	r2, #80
    lsl	r2, r0, #8
    ldrsb	r6, [r5, r0]
    .hword 0x0000
    asr	r3, r0, #18
    .hword 0x0000
    .hword 0xFED4, 0xFFFF   @ mrc2	15, 6, pc, cr4, cr15, {7}
    asr	r2, r4, #22
    .hword 0x0000
    asr	r6, r1, #14
    .hword 0x0000
    asr	r1, r5, #16
    .hword 0x0000
    strh	r4, [r4, #48]
    lsr	r2, r7, #1
    cmp	r3, #8
    .hword 0x0000
    asr	r5, r5, #20
    .hword 0x0000   @ pad to 4-byte boundary
