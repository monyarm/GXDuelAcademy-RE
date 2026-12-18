.file "_F_080EC780.S"
.thumb
F_080EC780:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r6, =UnkRam_03001860
    movs	r0, #0
    str	r0, [sp, #8]
    movs	r3, #0
.L_loop_2:
    movs	r5, #0
    ldr	r1, [sp, #8]
    lsl	r1, r1, #6
    mov	r9, r1
    add	r2, r6, #0
    add	r2, #28
    str	r2, [sp, #0]
    ldr	r7, [sp, #8]
    add	r7, #1
    mov	sl, r7
    add	r4, r6, #0
    ldr	r1, [sp, #8]
    lsl	r0, r1, #20
    movs	r2, #128
    lsl	r2, r2, #13
    add	r2, r2, r0
    mov	r8, r2
.L_loop:
    lsl	r0, r5, #21
    ldr	r7, =0xFF400000
    add	r0, r0, r7
    asr	r0, r0, #16
    lsl	r2, r5, #2
    movs	r1, #128
    lsl	r1, r1, #2
    add	r2, r2, r1
    add	r2, r9
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	ip, r2
    mov	r2, r8
    asr	r1, r2, #16
    mov	r2, ip
    str	r3, [sp, #4]
    bl	F_080A80D4
    str	r0, [r4, #0]
    movs	r1, #15
    ldrb	r7, [r0, #9]
    and	r1, r7
    movs	r2, #208
    orr	r1, r2
    strb	r1, [r0, #9]
    ldr	r1, [r4, #0]
    ldr	r0, =table_17D7178
    ldrh	r0, [r0, #12]
    strh	r0, [r1, #10]
    ldr	r1, [r4, #0]
    movs	r0, #31
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    ldmia	r4!, {r2}
    movs	r1, #96
    ldrh	r7, [r2, #20]
    and	r1, r7
    movs	r0, #7
    ldr	r7, [sp, #8]
    sub	r0, r0, r7
    lsl	r0, r0, #1
    add	r0, #3
    movs	r7, #31
    and	r0, r7
    orr	r1, r0
    strh	r1, [r2, #20]
    add	r5, #1
    ldr	r3, [sp, #4]
    cmp	r5, #3
    bls	.L_loop
    strh	r3, [r6, #16]
    strh	r3, [r6, #18]
    strh	r3, [r6, #20]
    strh	r3, [r6, #22]
    strh	r3, [r6, #24]
    strh	r3, [r6, #26]
    ldr	r6, [sp, #0]
    mov	r0, sl
    str	r0, [sp, #8]
    cmp	r0, #6
    bls	.L_loop_2
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
