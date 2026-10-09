.file "_F_0808A40A.S"
.thumb
    ldr	r0, [sp, #0]
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    movs	r0, #7
    .hword 0x0000
    stmia	r2!, {r1, r3, r4, r6, r7}
    lsr	r6, r0, #5
    movs	r2, #80
    lsl	r2, r0, #8
    .hword 0xFEA4, 0xFFFF   @ mcr2	15, 5, pc, cr4, cr15, {7}	@ <UNPREDICTABLE>
    ldr	r4, [r2, #96]
    lsr	r7, r7, #4
    str	r0, [r2, #24]
    lsl	r0, r0, #8
    sub	r5, #28
    lsr	r7, r7, #5
    ldr	r0, [r5, #112]
    lsr	r5, r7, #5
    ldr	r4, [r5, #112]
    lsr	r5, r7, #5
    ldr	r0, [r6, #112]
    lsr	r5, r7, #5
