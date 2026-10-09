.file "_F_08067E1A.S"
.thumb
    add	sp, #256
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    .hword 0xFD00, 0x0201   @ stc2	2, cr0, [r0, #-4]
    lsl	r5, r0, #21
    .hword 0x0000
    lsl	r4, r0, #21
    .hword 0x0000
    lsl	r4, r1, #31
    .hword 0x0000
    lsl	r4, r7, #30
    .hword 0x0000
    lsl	r7, r7, #15
    .hword 0xFFFC, 0x9EE0   @ vqrdmlah.s<illegal	width 64>	<illegal reg q12.5>, q14, d16[0]
    lsl	r1, r0, #8
    .hword 0xFE01, 0xFFFF   @ mcr2	15, 0, pc, cr1, cr15, {7}	@ <UNPREDICTABLE>
    movs	r2, #80
    lsl	r2, r0, #8
    ldrsb	r4, [r6, r0]
    .hword 0x0000
    ldrb	r7, [r7, #31]
    .hword 0xFF80, 0x5636   @ vmvn.i32	d5, #-2046820352	@ 0x86000000
    .hword 0x0000
    strh	r7, [r7, #2]
    .hword 0xFFFF   @ vsli.64	<illegal reg q13.5>, q8, #63	@ 0x3f
