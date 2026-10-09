.file "_F_080674DC.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #256
    add	r7, r0, #0
    ldr	r1, .L_pool
    ldrb	r0, [r1, #11]
    add	r5, r1, #0
    cmp	r0, #13
    bls	.L_skip
    bl	F_08067DAC
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, .L_pool_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
.L_pool:
    .word 0x02020C20
.L_pool_2:
    .word .L_jumptable
.L_jumptable:
    .word .L_case
    ldrb	r4, [r4, #6]
    lsr	r6, r0, #32
    ldrb	r4, [r2, #10]
    lsr	r6, r0, #32
    ldrb	r4, [r2, #11]
    lsr	r6, r0, #32
    ldrb	r4, [r4, #13]
    lsr	r6, r0, #32
    ldrb	r4, [r5, #22]
    lsr	r6, r0, #32
    ldrb	r4, [r5, #22]
    lsr	r6, r0, #32
    ldrb	r4, [r5, #22]
    lsr	r6, r0, #32
    ldrb	r4, [r5, #22]
    lsr	r6, r0, #32
    ldrb	r4, [r5, #22]
    lsr	r6, r0, #32
    ldrb	r0, [r7, #16]
    lsr	r6, r0, #32
    ldrb	r4, [r0, #20]
    lsr	r6, r0, #32
    ldrb	r4, [r7, #20]
    lsr	r6, r0, #32
    ldrb	r4, [r2, #22]
    lsr	r6, r0, #32
.L_case:
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r4, r0, #24
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r0, [r5, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #24
    bl	F_080666B8
    movs	r0, #59
    cmp	r7, #0
    beq	.L_skip_3
    ldr	r0, .L_pool_3
.L_skip_3:
    ldr	r1, [r5, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    movs	r2, #8
    bl	DrawDialogueNumber
    bl	F_08067E18
.L_pool_3:
    .word 0x0000803B
.L_skip_2:
    bl	F_08066668
    lsl	r0, r0, #16
    cmp	r0, #0
    .hword 0xD004   @ beq.n	0x806758c
    strb	r4, [r5, #10]
    strb	r4, [r5, #11]
