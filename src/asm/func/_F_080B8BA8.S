.file "_F_080B8BA8.S"
.thumb
F_080B8BA8:
    push	{r4, r5, r6, lr}
    ldr	r2, =CardListScreen
    ldr	r0, =CardListScreen_unk_18DE_0
    add	r1, r2, r0
    movs	r0, #15
    ldrh	r1, [r1, #0]
    and	r0, r1
    sub	r0, #1
    add	r5, r2, #0
    cmp	r0, #4
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case_2:
    ldr	r1, =0x000018DC
    add	r4, r5, r1
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r6, =0xFFFFF00F
    add	r1, r6, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #0]
    lsl	r1, r1, #20
    lsr	r2, r1, #24
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #1
    movs	r3, #236
    lsl	r3, r3, #1
    add	r2, r0, r3
    lsr	r1, r1, #24
    lsl	r0, r1, #2
    add	r0, r0, r1
    add	r1, r0, #0
    add	r1, #92
    add	r0, r2, #0
    movs	r2, #1
    bl	DrawPasswordCard
    movs	r0, #0
    movs	r1, #112
    movs	r2, #0
    bl	DrawPasswordCard
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    cmp	r0, #3
    bhi	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    ldr	r0, =0x000018DE
    add	r2, r5, r0
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r3, =0x000018DC
    add	r4, r5, r3
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r6, =0xFFFFF00F
    add	r1, r6, #0
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #0]
    lsl	r1, r1, #20
    lsr	r2, r1, #24
    lsl	r0, r2, #2
    add	r0, r0, r2
    lsl	r0, r0, #1
    movs	r2, #128
    lsl	r2, r2, #2
    sub	r2, r2, r0
    lsr	r1, r1, #24
    lsl	r0, r1, #2
    add	r0, r0, r1
    movs	r1, #112
    sub	r1, r1, r0
    add	r0, r2, #0
    movs	r2, #0
    bl	DrawPasswordCard
    movs	r0, #0
    movs	r1, #112
    movs	r2, #1
    bl	DrawPasswordCard
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    cmp	r0, #3
    bls	.L_skip_2
    ldr	r0, =0x000018DE
    add	r2, r5, r0
    b	.L_skip_4
    .ltorg
.L_case_4:
    ldr	r3, =0x000018DC
    add	r4, r5, r3
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r6, =0xFFFFF00F
    add	r0, r6, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r1, #112
    movs	r0, #0
    movs	r2, #1
    bl	DrawPasswordCard
    ldrh	r2, [r4, #0]
    lsl	r0, r2, #20
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip_2
    ldr	r1, =0x000018DE
    add	r0, r5, r1
    ldr	r1, =0xFFFF & ~CardListScreen_unk_18DE_0_MASK
    ldrh	r3, [r0, #0]
    and	r1, r3
    strh	r1, [r0, #0]
    add	r0, r6, #0
    and	r0, r2
    b	.L_skip_5
    .ltorg
.L_case_5:
    ldr	r0, =0x000018DC
    add	r4, r5, r0
    ldrh	r2, [r4, #0]
    lsl	r1, r2, #20
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r6, =0xFFFFF00F
    add	r0, r6, #0
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #0]
    lsl	r0, r0, #20
    lsr	r0, r0, #24
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #1
    movs	r0, #160
    sub	r1, r0, r1
    movs	r0, #0
    movs	r2, #1
    bl	DrawPasswordCard
    ldrh	r3, [r4, #0]
    lsl	r0, r3, #20
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip_2
    ldr	r1, =0x000018DE
    add	r2, r5, r1
.L_skip_4:
    ldr	r0, =0xFFFF & ~CardListScreen_unk_18DE_0_MASK
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    strh	r0, [r2, #0]
    add	r0, r6, #0
    and	r0, r3
.L_skip_5:
    strh	r0, [r4, #0]
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case:
    movs	r0, #0
    movs	r1, #112
    movs	r2, #1
    bl	DrawPasswordCard
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
