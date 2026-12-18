.file "_F_08002138.S"
.thumb
F_08002138:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #16
    str	r3, [sp, #4]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r1, [sp, #0]
    lsl	r1, r0, #16
    lsr	r1, r1, #16
    str	r1, [sp, #8]
    lsr	r0, r0, #16
    mov	sl, r0
    cmp	r2, #0
    beq	.L_skip
    movs	r0, #0
    mov	r9, r0
.L_loop_3:
    movs	r5, #0
    mov	r1, r9
    add	r1, #1
    str	r1, [sp, #12]
.L_loop_2:
    ldrh	r6, [r2, #0]
    movs	r4, #0
    add	r7, r2, #2
    add	r0, r5, #1
    mov	r8, r0
.L_loop:
    lsl	r0, r4, #2
    add	r2, r6, #0
    asr	r2, r0
    movs	r0, #15
    and	r2, r0
    cmp	r2, #0
    beq	.L_skip_2
    ldr	r1, [sp, #8]
    add	r0, r1, r4
    lsl	r1, r5, #2
    add	r0, r0, r1
    ldr	r1, [sp, #0]
    add	r2, r2, r1
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    mov	r1, sl
    add	r1, r9
    ldr	r3, [sp, #4]
    bl	F_08002090
.L_skip_2:
    add	r0, r4, #1
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    cmp	r4, #3
    bls	.L_loop
    add	r2, r7, #0
    mov	r1, r8
    lsl	r0, r1, #16
    lsr	r5, r0, #16
    cmp	r5, #1
    bls	.L_loop_2
    ldr	r1, [sp, #12]
    lsl	r0, r1, #16
    lsr	r0, r0, #16
    mov	r9, r0
    cmp	r0, #7
    bls	.L_loop_3
.L_skip:
    add	sp, #16
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
