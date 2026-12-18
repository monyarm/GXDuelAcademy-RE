.file "_F_080F2574.S"
.thumb
F_080F2574:
@ stays asm: libgcc lib1funcs.asm __udivsi3
    cmp	r1, #0
    beq	.L_skip
    movs	r3, #1
    movs	r2, #0
    push	{r4}
    cmp	r0, r1
    bcc	.L_skip_2
    movs	r4, #1
    lsl	r4, r4, #28
F_080F2586:
    cmp	r1, r4
    bcs	F_080F2594
    cmp	r1, r0
    bcs	F_080F2594
    lsl	r1, r1, #4
    lsl	r3, r3, #4
    b	F_080F2586
F_080F2594:
    lsl	r4, r4, #3
.L_loop:
    cmp	r1, r4
    bcs	.L_skip_3
    cmp	r1, r0
F_080F259C:
    bcs	.L_skip_3
F_080F259E:
    lsl	r1, r1, #1
F_080F25A0:
    lsl	r3, r3, #1
    b	.L_loop
.L_skip_3:
    cmp	r0, r1
    bcc	.L_skip_4
    sub	r0, r0, r1
    orr	r2, r3
.L_skip_4:
    lsr	r4, r1, #1
    cmp	r0, r4
    bcc	.L_skip_5
    sub	r0, r0, r4
    lsr	r4, r3, #1
    orr	r2, r4
.L_skip_5:
    lsr	r4, r1, #2
    cmp	r0, r4
    bcc	.L_skip_6
    sub	r0, r0, r4
    lsr	r4, r3, #2
    orr	r2, r4
.L_skip_6:
    lsr	r4, r1, #3
    cmp	r0, r4
F_080F25C8:
    bcc	.L_skip_7
    sub	r0, r0, r4
F_080F25CC:
    lsr	r4, r3, #3
    orr	r2, r4
.L_skip_7:
    cmp	r0, #0
    beq	.L_skip_2
    lsr	r3, r3, #4
    beq	.L_skip_2
    lsr	r1, r1, #4
F_080F25DA:
    b	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
F_080F25DE:
    pop	{r4}
    mov	pc, lr
.L_skip:
    push	{lr}
    bl	MovPcLr
    movs	r0, #0
    pop	{pc}
