.file "_F_08089524.S"
.thumb
F_08089524:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r0, =CardListData
    mov	r9, r0
    movs	r4, #0
    ldr	r0, =CardListParams
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #20
    cmp	r0, #5
    beq	.L_skip
    cmp	r0, #6
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    bl	F_08089024
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r1, r1, r2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    bl	F_0808919C
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =CardListScreen
    ldr	r0, =CardListScreen_unk_1818_0
    add	r1, r1, r0
.L_skip_5:
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CardListParams
    ldr	r0, [r0, #0]
    ldr	r1, =0x001FF800
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #4
    cmp	r0, r1
    bne	.L_skip_4
    movs	r4, #1
.L_skip_4:
    cmp	r4, #0
    beq	.L_skip_6
    ldr	r0, =CardListData_unk_70C0_0
    add	r0, r9
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #20
    lsr	r1, r1, #18
    add	r1, r9
    ldr	r4, =CardListParams
    ldr	r0, [r4, #4]
    movs	r2, #4
    bl	LoadDataInWordChuncks
    ldr	r0, =0xFFFFF801
    ldrh	r1, [r4, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strh	r0, [r4, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    movs	r6, #0
    ldr	r1, =CardListParams
    ldrh	r2, [r1, #8]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    sub	r0, #1
    add	r7, r1, #0
    cmp	r0, #5
    bhi	.L_case_3
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case
    .word .L_case
.L_case:
    ldr	r1, [r7, #0]
    lsl	r1, r1, #11
    ldrh	r2, [r7, #0]
    lsl	r0, r2, #21
    lsr	r1, r1, #22
    lsr	r0, r0, #22
    cmp	r1, r0
    bls	.L_case_3
    b	.L_loop
.L_case_2:
    ldr	r0, =0x000007FE
    ldrh	r1, [r7, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
.L_case_3:
    movs	r5, #0
    ldr	r0, =CardListData_unk_70BE_0
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    bge	.L_skip_8
    ldr	r7, =CardListParams
    mov	r8, r7
    mov	r4, r9
.L_loop_2:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #30
    cmp	r0, #0
    beq	.L_skip_9
    lsl	r1, r6, #2
    mov	r2, r8
    ldr	r0, [r2, #4]
    add	r0, r0, r1
    add	r6, #1
    add	r1, r4, #0
    movs	r2, #4
    bl	LoadDataInWordChuncks
.L_skip_9:
    add	r4, #4
    add	r5, #1
    ldr	r0, =CardListData_unk_70BE_0
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_8:
    ldr	r1, =0x000003FF
    add	r0, r1, #0
    and	r6, r0
    lsl	r1, r6, #1
    ldr	r0, =0xFFFFF801
    ldrh	r2, [r7, #0]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #0]
.L_skip_7:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
