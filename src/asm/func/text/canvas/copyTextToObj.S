.file "copyTextToObj.S"
.thumb
CopyTextToObj:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    mov	ip, r0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    ldr	r3, =TextState
    movs	r0, #128
    ldrb	r1, [r3, #15]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    mov	r0, ip
    add	r1, r4, #0
    bl	F_080E0DDC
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
    movs	r2, #0
    mov	r8, r2
    ldr	r0, [r3, #8]
    lsl	r1, r0, #14
    lsr	r0, r1, #24
    cmp	r2, r0
    bge	.L_skip_2
    add	r0, r3, #0
    ldrh	r3, [r0, #8]
    lsl	r3, r3, #22
    str	r3, [sp, #4]
    str	r1, [sp, #0]
.L_loop_3:
    mov	r3, ip
    movs	r1, #0
    ldr	r5, [sp, #4]
    lsr	r0, r5, #24
    add	r2, #1
    mov	sl, r2
    cmp	r1, r0
    bge	.L_skip_3
    ldr	r7, =TextState
    ldr	r7, [r7, #0]
    mov	r9, r7
    ldr	r6, =0x0000FFF0
    and	r6, r4
.L_loop_2:
    mov	r2, r8
    lsl	r0, r2, #6
    mov	r5, r9
    add	r2, r5, r0
    movs	r7, #1
    add	r8, r7
    add	r1, #1
    str	r1, [sp, #8]
    movs	r5, #15
.L_loop:
    strh	r4, [r3, #0]
    ldrb	r0, [r2, #0]
    cmp	r0, #0
    beq	.L_skip_4
    strh	r6, [r3, #0]
    add	r0, r6, #0
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strh	r0, [r3, #0]
.L_skip_4:
    ldrb	r0, [r2, #1]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =0x0000FF0F
    ldrh	r7, [r3, #0]
    and	r1, r7
    strh	r1, [r3, #0]
    ldrb	r7, [r2, #1]
    lsl	r0, r7, #4
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_5:
    ldrb	r0, [r2, #2]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =0x0000F0FF
    ldrh	r0, [r3, #0]
    and	r1, r0
    strh	r1, [r3, #0]
    ldrb	r7, [r2, #2]
    lsl	r0, r7, #8
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_6:
    ldrb	r0, [r2, #3]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =0x00000FFF
    ldrh	r0, [r3, #0]
    and	r1, r0
    strh	r1, [r3, #0]
    ldrb	r7, [r2, #3]
    lsl	r0, r7, #12
    orr	r1, r0
    strh	r1, [r3, #0]
.L_skip_7:
    add	r2, #4
    add	r3, #2
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    ldr	r1, [sp, #8]
    ldr	r2, =TextState
    ldrh	r2, [r2, #8]
    lsl	r0, r2, #22
    lsr	r0, r0, #24
    cmp	r1, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r3, #128
    lsl	r3, r3, #3
    add	ip, r3
    mov	r2, sl
    ldr	r5, [sp, #0]
    lsr	r0, r5, #24
    cmp	r2, r0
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
