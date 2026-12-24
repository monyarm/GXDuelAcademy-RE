.file "_F_08087258.S"
.thumb
F_08087258:
    push	{lr}
    ldr	r1, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #4
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #0
    bl	GoToNextListEntry
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    b	.L_return
.L_skip_2:
    ldr	r2, =0x00001821
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #26
    lsr	r0, r0, #28
    movs	r2, #128
    lsl	r2, r2, #8
    add	r1, r2, #0
    orr	r1, r0
    movs	r0, #3
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #29
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	PushCardListCommand
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
