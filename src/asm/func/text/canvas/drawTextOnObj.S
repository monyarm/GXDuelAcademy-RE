.file "drawTextOnObj.S"
.thumb
DrawTextOnObj:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    add	r7, r0, #0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r2, =TextState
    movs	r0, #128
    ldrb	r1, [r2, #15]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r7, #0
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
    movs	r3, #0
    mov	ip, r3
    ldr	r0, [r2, #8]
    lsl	r1, r0, #14
    lsr	r0, r1, #24
    cmp	r3, r0
    bge	.L_skip_2
    add	r0, r2, #0
    ldrh	r5, [r0, #8]
    lsl	r5, r5, #22
    str	r5, [sp, #4]
    str	r1, [sp, #0]
.L_loop_3:
    add	r2, r7, #0
    movs	r1, #0
    ldr	r6, [sp, #4]
    lsr	r0, r6, #24
    add	r3, #1
    mov	r9, r3
    cmp	r1, r0
    bge	.L_skip_3
    ldr	r0, =TextState
    ldr	r0, [r0, #0]
    mov	r8, r0
    ldr	r3, =0x00000FFF
    mov	sl, r3
.L_loop_2:
    mov	r5, ip
    lsl	r0, r5, #6
    mov	r6, r8
    add	r3, r6, r0
    movs	r0, #1
    add	ip, r0
    add	r1, #1
    str	r1, [sp, #8]
    movs	r5, #15
.L_loop:
    cmp	r4, #0
    beq	.L_skip_4
    strh	r4, [r2, #0]
.L_skip_4:
    ldrb	r0, [r3, #0]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =0x0000FFF0
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldrb	r6, [r3, #0]
    orr	r0, r6
    strh	r0, [r2, #0]
.L_skip_5:
    ldrb	r0, [r3, #1]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x0000FF0F
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldrb	r6, [r3, #1]
    lsl	r0, r6, #4
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_6:
    ldrb	r0, [r3, #2]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x0000F0FF
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldrb	r6, [r3, #2]
    lsl	r0, r6, #8
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_7:
    ldrb	r0, [r3, #3]
    cmp	r0, #0
    beq	.L_skip_8
    mov	r1, sl
    ldrh	r0, [r2, #0]
    and	r1, r0
    strh	r1, [r2, #0]
    ldrb	r6, [r3, #3]
    lsl	r0, r6, #12
    orr	r1, r0
    strh	r1, [r2, #0]
.L_skip_8:
    add	r3, #4
    add	r2, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    ldr	r1, [sp, #8]
    ldr	r3, =TextState
    ldrh	r3, [r3, #8]
    lsl	r0, r3, #22
    lsr	r0, r0, #24
    cmp	r1, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r5, #128
    lsl	r5, r5, #3
    add	r7, r7, r5
    mov	r3, r9
    ldr	r6, [sp, #0]
    lsr	r0, r6, #24
    cmp	r3, r0
    blt	.L_loop_3
.L_skip_2:
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
