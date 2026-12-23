.file "copyTextToBg.S"
.thumb
CopyTextToBg:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    ldr	r2, =TextState
    movs	r0, #128
    ldrb	r1, [r2, #15]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080E0CB8
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #15
    and	r5, r0
    lsl	r0, r5, #4
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    lsl	r0, r5, #8
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r5, r0, #16
    movs	r6, #0
    ldrh	r3, [r2, #8]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    ldr	r0, [r2, #8]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    mul	r0, r1
    cmp	r6, r0
    bge	.L_return
    mov	r8, r2
    movs	r7, #44
    add	r7, r8
    mov	r9, r7
.L_loop_2:
    lsl	r1, r6, #6
    mov	r2, r8
    ldr	r0, [r2, #0]
    add	r2, r0, r1
    movs	r0, #1
    mov	r3, r9
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    add	r1, r2, #0
    movs	r2, #32
    bl	F_080E1C9C
    add	r4, #32
    add	r6, #1
    mov	sl, r6
    b	.L_skip_3
.L_skip_2:
    add	r6, #1
    mov	sl, r6
    ldr	r3, =0x0000FFF0
    and	r3, r5
    ldr	r7, =0x0000FF0F
    mov	ip, r7
    movs	r6, #15
.L_loop:
    strh	r5, [r4, #0]
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_4
    strh	r3, [r4, #0]
    add	r0, r3, #0
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_4:
    ldrb	r0, [r2, #1]
    cmp	r0, #0
    beq	.L_skip_5
    mov	r0, ip
    ldrh	r7, [r4, #0]
    and	r0, r7
    strh	r0, [r4, #0]
    ldrb	r7, [r2, #1]
    lsl	r1, r7, #4
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_5:
    ldrb	r0, [r2, #2]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x0000F0FF
    add	r0, r1, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    strh	r0, [r4, #0]
    ldrb	r7, [r2, #2]
    lsl	r1, r7, #8
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_6:
    ldrb	r0, [r2, #3]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00000FFF
    add	r0, r1, #0
    ldrh	r7, [r4, #0]
    and	r0, r7
    strh	r0, [r4, #0]
    ldrb	r7, [r2, #3]
    lsl	r1, r7, #12
    orr	r0, r1
    strh	r0, [r4, #0]
.L_skip_7:
    add	r4, #2
    add	r2, #4
    sub	r6, #1
    cmp	r6, #0
    bge	.L_loop
.L_skip_3:
    mov	r6, sl
    mov	r1, r8
    ldrh	r1, [r1, #8]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    mov	r2, r8
    ldr	r1, [r2, #8]
    lsl	r1, r1, #14
    lsr	r1, r1, #24
    mul	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
