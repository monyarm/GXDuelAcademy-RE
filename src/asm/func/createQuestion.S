.file "createQuestion.S"
.thumb
CreateQuestion:
    push	{lr}
    add	r1, r0, #0
    cmp	r1, #0
    beq	.L_skip
    ldr	r0, =UnkRam_020278D1
    bl	F_080E1E08
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =PromptState
    strb	r1, [r0, #1]
.L_skip_2:
    ldr	r1, =PromptState
    ldr	r2, =0x00000201
    add	r0, r1, r2
    movs	r2, #0
    strb	r2, [r0, #0]
    ldr	r3, =0x00000401
    add	r0, r1, r3
    strb	r2, [r0, #0]
    ldr	r3, =0x00000601
    add	r0, r1, r3
    strb	r2, [r0, #0]
    ldr	r0, =0x00000802
    add	r3, r1, r0
    movs	r0, #7
    strb	r0, [r3, #0]
    ldr	r3, =0x00000801
    add	r0, r1, r3
    strb	r2, [r0, #0]
    add	r3, #5
    add	r0, r1, r3
    strb	r2, [r0, #0]
    add	r3, #18
    add	r0, r1, r3
    strb	r2, [r0, #0]
    sub	r3, #2
    add	r0, r1, r3
    strh	r2, [r0, #0]
    sub	r3, #2
    add	r0, r1, r3
    strh	r2, [r0, #0]
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
