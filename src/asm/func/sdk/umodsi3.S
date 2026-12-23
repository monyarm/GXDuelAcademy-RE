.file "umodsi3.S"
.thumb
@ stays asm: libgcc lib1funcs.asm __umodsi3
__umodsi3:
    cmp	r1, #0
    beq	.L_skip
    movs	r3, #1
    cmp	r0, r1
    bcs	.L_skip_2
    mov	pc, lr
.L_skip_2:
    push	{r4}
    movs	r4, #1
    lsl	r4, r4, #28
.L_loop:
    cmp	r1, r4
    bcs	.L_skip_3
    cmp	r1, r0
    bcs	.L_skip_3
    lsl	r1, r1, #4
    lsl	r3, r3, #4
    b	.L_loop
.L_skip_3:
    lsl	r4, r4, #3
.L_loop_2:
    cmp	r1, r4
    bcs	.L_skip_4
    cmp	r1, r0
    bcs	.L_skip_4
    lsl	r1, r1, #1
    lsl	r3, r3, #1
.L_F_080F261A:
    b	.L_loop_2
.L_skip_4:
    movs	r2, #0
    cmp	r0, r1
.L_F_080F2620:
    bcc	.L_skip_5
    sub	r0, r0, r1
.L_skip_5:
    lsr	r4, r1, #1
    cmp	r0, r4
    bcc	.L_F_080F2636
    sub	r0, r0, r4
    mov	ip, r3
    movs	r4, #1
    ror	r3, r4
.L_F_080F2632:
    orr	r2, r3
    mov	r3, ip
.L_F_080F2636:
    lsr	r4, r1, #2
    cmp	r0, r4
    bcc	.L_skip_6
    sub	r0, r0, r4
.L_F_080F263E:
    mov	ip, r3
    movs	r4, #2
    ror	r3, r4
    orr	r2, r3
    mov	r3, ip
.L_skip_6:
    lsr	r4, r1, #3
    cmp	r0, r4
    bcc	.L_skip_7
    sub	r0, r0, r4
    mov	ip, r3
    movs	r4, #3
.L_F_080F2654:
    ror	r3, r4
    orr	r2, r3
.L_F_080F2658:
    mov	r3, ip
.L_skip_7:
    mov	ip, r3
    cmp	r0, #0
    beq	.L_skip_8
    lsr	r3, r3, #4
    beq	.L_skip_8
    lsr	r1, r1, #4
    b	.L_skip_4
.L_skip_8:
    movs	r4, #14
    lsl	r4, r4, #28
    and	r2, r4
    bne	.L_skip_9
    pop	{r4}
    mov	pc, lr
.L_skip_9:
    mov	r3, ip
    movs	r4, #3
    ror	r3, r4
    tst	r2, r3
    beq	.L_skip_10
    lsr	r4, r1, #3
    add	r0, r0, r4
.L_skip_10:
    mov	r3, ip
    movs	r4, #2
    ror	r3, r4
    tst	r2, r3
    beq	.L_skip_11
    lsr	r4, r1, #2
    add	r0, r0, r4
.L_skip_11:
    mov	r3, ip
    movs	r4, #1
    ror	r3, r4
    tst	r2, r3
    beq	.L_return
    lsr	r4, r1, #1
    add	r0, r0, r4
.L_return:
    pop	{r4}
    mov	pc, lr
.L_skip:
    push	{lr}
    bl	__div0
    movs	r0, #0
.L_F_080F26AA:
    pop	{pc}
