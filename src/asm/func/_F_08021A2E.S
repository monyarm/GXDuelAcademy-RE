.file "_F_08021A2E.S"
.thumb
    add	sp, #40
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
    lsr	r0, r4, #16
    lsl	r2, r0, #8
    strh	r4, [r7, #0]
    .hword 0x0000
    asr	r3, r4, #25
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    cmp	r3, #8
    .hword 0x0000
    cmp	r2, #235
    .hword 0x0000
    strh	r4, [r4, #48]
    lsr	r2, r7, #1
    asr	r1, r1, #22
    .hword 0x0000
    asr	r7, r7, #31
    .hword 0x0000
    cmp	r2, #241
    .hword 0x0000
    asr	r7, r6, #15
    .hword 0x0000
    asr	r4, r6, #3
    .hword 0x0000
    asr	r3, r1, #20
    .hword 0x0000
    asr	r6, r7, #31
    .hword 0x0000   @ pad to 4-byte boundary
