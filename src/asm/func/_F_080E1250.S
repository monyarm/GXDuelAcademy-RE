.file "_F_080E1250.S"
.thumb
F_080E1250:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    mov	r8, r0
    ldr	r1, =TextState
    movs	r0, #128
    ldrb	r2, [r1, #15]
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    add	r6, r1, #0
    cmp	r2, #0
    beq	.L_skip
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, [r6, #20]
    str	r0, [r6, #24]
    strh	r2, [r6, #38]
    ldrh	r7, [r6, #8]
    lsl	r0, r7, #22
    lsr	r0, r0, #24
    cmp	r2, r0
    bcs	.L_skip_2
    add	r4, r6, #0
    ldr	r0, =0x0000FFF0
    mov	ip, r0
    ldr	r1, =0x0000FF0F
    mov	r9, r1
.L_loop_2:
    ldrh	r2, [r4, #42]
    lsl	r0, r2, #6
    add	r0, r8
    str	r0, [r4, #28]
    movs	r0, #0
    strh	r0, [r4, #40]
.L_loop:
    ldrh	r1, [r4, #32]
    cmp	r1, #0
    beq	.L_skip_3
    ldr	r0, [r6, #24]
    strh	r1, [r0, #0]
.L_skip_3:
    ldr	r5, [r4, #28]
    ldrb	r0, [r5, #0]
    ldr	r2, [r4, #24]
    add	r3, r5, #0
    cmp	r0, #0
    beq	.L_skip_4
    mov	r0, ip
    ldrh	r7, [r2, #0]
    and	r0, r7
    strh	r0, [r2, #0]
    ldrb	r1, [r3, #0]
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_4:
    ldrb	r0, [r3, #1]
    cmp	r0, #0
    beq	.L_skip_5
    mov	r0, r9
    ldrh	r7, [r2, #0]
    and	r0, r7
    strh	r0, [r2, #0]
    ldrb	r7, [r3, #1]
    lsl	r1, r7, #4
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_5:
    ldrb	r0, [r3, #2]
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =0x0000F0FF
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldrb	r7, [r3, #2]
    lsl	r1, r7, #8
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_6:
    ldrb	r0, [r3, #3]
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =0x00000FFF
    ldrh	r1, [r2, #0]
    and	r0, r1
    strh	r0, [r2, #0]
    ldrb	r3, [r3, #3]
    lsl	r1, r3, #12
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_7:
    add	r0, r5, #4
    str	r0, [r4, #28]
    add	r0, r2, #2
    str	r0, [r4, #24]
    ldrh	r0, [r4, #40]
    add	r0, #1
    strh	r0, [r4, #40]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #15
    bls	.L_loop
    ldrh	r0, [r4, #42]
    add	r0, #1
    strh	r0, [r4, #42]
    ldrh	r0, [r4, #38]
    add	r0, #1
    strh	r0, [r4, #38]
    ldrh	r2, [r4, #8]
    lsl	r1, r2, #22
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #24
    cmp	r0, r1
    bcc	.L_loop_2
.L_skip_2:
    ldrh	r7, [r6, #34]
    lsl	r1, r7, #5
    ldr	r0, [r6, #20]
    add	r0, r0, r1
    str	r0, [r6, #20]
    ldrh	r1, [r6, #36]
    add	r1, #1
    strh	r1, [r6, #36]
    ldr	r0, [r6, #8]
    lsl	r0, r0, #14
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsr	r0, r0, #24
    cmp	r1, r0
    bcc	.L_skip_8
    movs	r0, #5
    neg	r0, r0
    ldrb	r1, [r6, #16]
    and	r0, r1
    strb	r0, [r6, #16]
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_8:
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
