.file "_F_080AD9E0.S"
.thumb
F_080AD9E0:
    push	{r4, r5, r6, lr}
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    ldr	r3, =CardListScreen
    ldr	r0, =CardListScreen_unk_18DB
    add	r2, r3, r0
    add	r0, #1
    add	r1, r3, r0
    movs	r0, #15
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r1, r0, #8
    ldr	r0, =card_total_number
    ldrb	r2, [r2, #0]
    orr	r1, r2
    ldrh	r0, [r0, #0]
    cmp	r1, r0
    bhi	.L_return
    cmp	r1, #0
    beq	.L_return
    cmp	r4, #0
    beq	.L_skip
    ldr	r0, =0x000018DD
    add	r1, r3, r0
    movs	r0, #16
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r2, #196
    lsl	r2, r2, #2
    cmp	r0, #0
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r1, =0x000018DD
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    movs	r2, #196
    lsl	r2, r2, #2
    cmp	r0, #0
    blt	.L_skip_2
.L_skip_3:
    add	r2, #128
.L_skip_2:
    add	r0, r6, #4
    add	r1, r5, #0
    add	r1, #12
    lsl	r1, r1, #16
    orr	r0, r1
    lsr	r2, r2, #1
    movs	r3, #128
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #128
    bl	F_080E30D8
    cmp	r4, #0
    beq	.L_skip_4
    ldr	r0, =CardListScreen
    ldr	r1, =0x000018DD
    add	r0, r0, r1
    movs	r1, #16
    ldrb	r0, [r0, #0]
    and	r1, r0
    movs	r2, #14
    cmp	r1, #0
    beq	.L_skip_5
    b	.L_skip_6
    .ltorg
.L_skip_4:
    ldr	r0, =CardListScreen
    ldr	r3, =0x000018DD
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    movs	r2, #14
    cmp	r0, #0
    blt	.L_skip_5
.L_skip_6:
    movs	r2, #15
.L_skip_5:
    lsl	r0, r5, #16
    orr	r0, r6
    lsl	r2, r2, #12
    ldr	r3, =0x00000B18
    add	r1, r3, #0
    orr	r2, r1
    movs	r1, #192
    bl	AddOamEntry
.L_return:
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
