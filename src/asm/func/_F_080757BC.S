.file "_F_080757BC.S"
.thumb
F_080757BC:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #36
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    add	r0, r4, #0
    mov	r1, sp
    bl	F_080750A0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r4, #24
    lsr	r7, r0, #24
    movs	r6, #0
    b	.L_skip_2
.L_loop:
    lsl	r1, r6, #1
    add	r0, sp, #4
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    ldrh	r0, [r0, #0]
    lsr	r4, r0, #8
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800F26C
    movs	r0, #31
    and	r4, r0
    lsl	r4, r4, #10
    movs	r0, #128
    lsl	r0, r0, #8
    orr	r4, r0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E38C
    add	r6, #1
.L_skip_2:
    mov	r0, sp
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    cmp	r6, r0
    blt	.L_loop
    add	r4, r7, #0
    add	r0, r4, #0
    movs	r1, #0
    bl	F_0800F26C
    movs	r0, #1
    movs	r1, #0
    bl	FindFreeMonsterZone
    movs	r1, #63
    and	r1, r0
    lsl	r1, r1, #4
    ldr	r0, =0x00008008
    orr	r1, r0
    add	r0, r4, #0
    bl	F_0800E38C
    movs	r0, #1
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_skip_3:
    add	sp, #36
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
