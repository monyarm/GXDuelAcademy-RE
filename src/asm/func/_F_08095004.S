.file "_F_08095004.S"
.thumb
F_08095004:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r7, r0, #0
    add	r4, r1, #0
    movs	r5, #26
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #28]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #18
.L_skip:
    ldr	r3, =0x00000E0C
    str	r2, [sp, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    add	r2, r5, #0
    bl	F_08098504
    add	r4, r0, #0
    ldr	r0, =PromptState
    ldr	r1, =PromptState_unk_801
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip_2
    ldrb	r1, [r6, #27]
    add	r1, #12
    lsl	r0, r5, #3
    cmp	r1, r0
    ble	.L_skip_2
    strb	r7, [r6, #27]
    add	r4, #14
.L_skip_2:
    ldr	r2, =DuelFieldState
    ldrh	r0, [r2, #28]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r0, #128
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldrb	r0, [r2, #27]
    add	r0, #64
    strb	r0, [r2, #27]
.L_skip_3:
    add	r0, r4, #0
    add	r0, #14
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
