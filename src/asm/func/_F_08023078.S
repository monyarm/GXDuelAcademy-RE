.file "_F_08023078.S"
.thumb
F_08023078:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #28
    str	r0, [sp, #24]
    mov	r8, r1
    movs	r5, #0
    cmp	r5, r8
    bge	.L_skip
    ldr	r0, =EffectContext
    mov	sl, r0
.L_loop_2:
    mov	r1, r8
    sub	r0, r1, r5
    ldr	r2, [sp, #24]
    add	r0, r0, r2
    sub	r0, #1
    ldrb	r3, [r0, #0]
    lsl	r1, r5, #1
    add	r0, r1, r5
    lsl	r0, r0, #3
    add	r0, sl
    movs	r4, #169
    lsl	r4, r4, #3
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    mov	r9, r1
    add	r6, r5, #1
    cmp	r3, r0
    beq	.L_skip_2
    movs	r7, #1
    neg	r7, r7
    add	r1, r6, #0
    cmp	r6, r8
    bge	.L_skip_3
    lsl	r0, r6, #1
    add	r0, r0, r6
    lsl	r0, r0, #3
    add	r0, r0, r4
    mov	r4, sl
    add	r2, r0, r4
    mov	ip, r7
.L_loop:
    ldrh	r4, [r2, #0]
    lsl	r0, r4, #23
    lsr	r0, r0, #24
    cmp	r0, r3
    bne	.L_skip_4
    add	r7, r1, #0
.L_skip_4:
    add	r2, #24
    add	r1, #1
    cmp	r1, r8
    bge	.L_skip_3
    cmp	r7, ip
    beq	.L_loop
.L_skip_3:
    movs	r0, #1
    neg	r0, r0
    cmp	r1, r0
    bne	.L_skip_5
    ldr	r0, =table_17D621C + 0x120
    movs	r1, #42
    ldr	r2, =table_17D621C + 0x13C
    movs	r3, #0
    bl	AgbAssert
.L_skip_5:
    add	r5, r9
    lsl	r5, r5, #3
    ldr	r0, =EffectContext + EffectContext_chain + CardChain_unk_242 + 0x2
    add	r5, r5, r0
    mov	r0, sp
    add	r1, r5, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    lsl	r4, r7, #1
    add	r4, r4, r7
    lsl	r4, r4, #3
    ldr	r1, =EffectContext + EffectContext_chain + CardChain_unk_242 + 0x2
    add	r4, r4, r1
    add	r0, r5, #0
    add	r1, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    add	r0, r4, #0
    mov	r1, sp
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_skip_2:
    add	r5, r6, #0
    cmp	r5, r8
    blt	.L_loop_2
.L_skip:
    add	sp, #28
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
