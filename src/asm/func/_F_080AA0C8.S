.file "_F_080AA0C8.S"
.thumb
F_080AA0C8:
    push	{r4, r5, lr}
    movs	r5, #3
    ldr	r1, =ScreenWork
    ldrb	r3, [r1, #2]
    lsl	r0, r3, #28
    lsr	r0, r0, #28
    add	r3, r1, #0
    cmp	r0, #5
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_5
.L_case:
    ldrb	r0, [r3, #20]
    lsl	r1, r0, #26
    lsr	r0, r1, #7
    movs	r2, #224
    lsl	r2, r2, #14
    add	r0, r0, r2
    lsr	r4, r0, #16
    lsr	r1, r1, #26
    cmp	r1, #9
    bls	.L_skip_2
    b	.L_skip_3
.L_case_2:
    ldrb	r0, [r3, #20]
    lsl	r1, r0, #26
    lsr	r0, r1, #6
    movs	r2, #224
    lsl	r2, r2, #14
    add	r0, r0, r2
    lsr	r4, r0, #16
    lsr	r1, r1, #26
    cmp	r1, #4
    bls	.L_skip_2
.L_skip_3:
    add	r4, #8
.L_skip_2:
    ldrh	r3, [r3, #20]
    lsl	r0, r3, #22
    lsr	r0, r0, #28
    lsl	r0, r0, #20
    movs	r3, #128
    lsl	r3, r3, #14
    add	r0, r0, r3
    lsr	r2, r0, #16
    b	.L_skip
.L_case_3:
    ldrb	r1, [r3, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    movs	r1, #88
    mul	r0, r1
    add	r4, r0, #0
    add	r4, #56
    ldrh	r3, [r3, #20]
    lsl	r0, r3, #22
    lsr	r0, r0, #28
    lsl	r0, r0, #20
    movs	r2, #128
    lsl	r2, r2, #14
    add	r0, r0, r2
    lsr	r2, r0, #16
    b	.L_skip
.L_case_4:
    ldrb	r3, [r3, #0]
    lsl	r1, r3, #28
    lsr	r1, r1, #30
    sub	r1, #1
    lsl	r0, r1, #5
    sub	r0, r0, r1
    add	r0, #168
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    movs	r2, #136
    b	.L_skip
.L_case_5:
    movs	r5, #1
    movs	r4, #4
    movs	r2, #64
.L_skip:
    ldr	r0, =ScreenWork + 0x2C
    lsl	r1, r2, #16
    orr	r4, r1
    add	r3, r5, #0
    add	r1, r4, #0
    movs	r2, #0
    bl	ObjAnimeDraw
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
