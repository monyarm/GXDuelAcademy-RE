.file "_F_08009C94.S"
.thumb
F_08009C94:
    push	{lr}
    bl	F_08095FF8
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_801
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #6
    bgt	.L_skip
    cmp	r0, #0
    blt	.L_skip
    bl	F_08009834
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
