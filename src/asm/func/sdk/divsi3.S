.file "divsi3.S"
.thumb
__divsi3:
@ stays asm: libgcc lib1funcs.asm __divsi3
    cmp	r1, #0
    beq	.L_skip
    push	{r4}
    add	r4, r0, #0
    eor	r4, r1
    mov	ip, r4
    movs	r3, #1
    movs	r2, #0
    cmp	r1, #0
    bpl	.L_skip_2
    neg	r1, r1
.L_skip_2:
    cmp	r0, #0
    bpl	.L_skip_3
    neg	r0, r0
.L_skip_3:
    cmp	r0, r1
.L_F_080F242A:
    bcc	.L_F_080F2486
.L_F_080F242C:
    movs	r4, #1
.L_F_080F242E:
    lsl	r4, r4, #28
.L_loop:
    cmp	r1, r4
.L_F_080F2432:
    bcs	.L_skip_4
    cmp	r1, r0
    bcs	.L_skip_4
    lsl	r1, r1, #4
    lsl	r3, r3, #4
    b	.L_loop
.L_skip_4:
    lsl	r4, r4, #3
.L_loop_2:
    cmp	r1, r4
    bcs	.L_F_080F244E
    cmp	r1, r0
    bcs	.L_F_080F244E
    lsl	r1, r1, #1
.L_F_080F244A:
    lsl	r3, r3, #1
    b	.L_loop_2
.L_F_080F244E:
    cmp	r0, r1
    bcc	.L_skip_5
    sub	r0, r0, r1
.L_F_080F2454:
    orr	r2, r3
.L_skip_5:
    lsr	r4, r1, #1
    cmp	r0, r4
    bcc	.L_skip_6
    sub	r0, r0, r4
    lsr	r4, r3, #1
    orr	r2, r4
.L_skip_6:
    lsr	r4, r1, #2
    cmp	r0, r4
    bcc	.L_skip_7
    sub	r0, r0, r4
    lsr	r4, r3, #2
    orr	r2, r4
.L_skip_7:
    lsr	r4, r1, #3
    cmp	r0, r4
    bcc	.L_F_080F247A
    sub	r0, r0, r4
    lsr	r4, r3, #3
    orr	r2, r4
.L_F_080F247A:
    cmp	r0, #0
    beq	.L_F_080F2486
    lsr	r3, r3, #4
    beq	.L_F_080F2486
    lsr	r1, r1, #4
    b	.L_F_080F244E
.L_F_080F2486:
    add	r0, r2, #0
    mov	r4, ip
    cmp	r4, #0
    bpl	.L_return
    neg	r0, r0
.L_return:
    pop	{r4}
.L_F_080F2492:
    mov	pc, lr
.L_skip:
    push	{lr}
.L_F_080F2496:
    bl	__div0
    movs	r0, #0
    pop	{pc}
    .hword 0x0000   @ pad to 4-byte boundary
