.file "drawTextOnBg.S"
.thumb
DrawTextOnBg:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r3, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r6, =TextState
    movs	r0, #128
    ldrb	r1, [r6, #15]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r3, #0
    add	r1, r4, #0
    bl	F_080E0CB8
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #15
    and	r4, r0
    lsl	r0, r4, #4
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    lsl	r0, r4, #8
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
    movs	r5, #0
    ldrh	r2, [r6, #8]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    ldr	r0, [r6, #8]
    lsl	r2, r0, #14
    lsr	r0, r2, #24
    mul	r0, r1
    cmp	r5, r0
    bge	.L_skip_2
    mov	sl, r6
    ldr	r7, [r6, #0]
    str	r7, [sp, #4]
    ldr	r0, =0x0000FFF0
    mov	r9, r0
    ldr	r1, =0x0000FF0F
    mov	r8, r1
    str	r2, [sp, #0]
    ldr	r2, =0x0000F0FF
    mov	ip, r2
.L_loop_2:
    lsl	r0, r5, #6
    ldr	r7, [sp, #4]
    add	r2, r7, r0
    add	r6, r5, #1
    movs	r5, #15
.L_loop:
    cmp	r4, #0
    beq	.L_skip_3
    strh	r4, [r3, #0]
.L_skip_3:
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_4
    mov	r0, r9
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    ldrb	r7, [r2, #0]
    orr	r0, r7
    strh	r0, [r3, #0]
.L_skip_4:
    ldrb	r0, [r2, #1]
    cmp	r0, #0
    beq	.L_skip_5
    mov	r0, r8
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    ldrb	r7, [r2, #1]
    lsl	r1, r7, #4
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_5:
    ldrb	r0, [r2, #2]
    cmp	r0, #0
    beq	.L_skip_6
    mov	r0, ip
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    ldrb	r7, [r2, #2]
    lsl	r1, r7, #8
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_6:
    ldrb	r0, [r2, #3]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =0x00000FFF
    ldrh	r1, [r3, #0]
    and	r0, r1
    strh	r0, [r3, #0]
    ldrb	r7, [r2, #3]
    lsl	r1, r7, #12
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_7:
    add	r3, #2
    add	r2, #4
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    add	r5, r6, #0
    mov	r1, sl
    ldrh	r1, [r1, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    ldr	r2, [sp, #0]
    lsr	r1, r2, #24
    mul	r0, r1
    cmp	r5, r0
    blt	.L_loop_2
.L_skip_2:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
