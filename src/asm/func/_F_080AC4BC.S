.file "_F_080AC4BC.S"
.thumb
F_080AC4BC:
    push	{r4, r5, lr}
    sub	sp, #20
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    ldr	r1, =TextState
    movs	r0, #2
    ldrb	r2, [r1, #8]
    orr	r0, r2
    strb	r0, [r1, #8]
    movs	r0, #10
    movs	r1, #2
    movs	r2, #1
    movs	r3, #12
    bl	F_080DF004
    ldr	r1, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    add	r0, r5, #0
    bl	F_080BB120
    add	r1, r0, #0
    add	r2, r5, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r0, sp
    movs	r3, #0
    bl	F_080AC43C
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    lsl	r1, r5, #3
    add	r1, r1, r5
    lsl	r1, r1, #2
    ldr	r0, =UnkRam_02004AE8
    add	r1, r1, r0
    add	r2, r5, #1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r0, sp
    movs	r3, #0
    bl	F_080AC43C
.L_skip_2:
    mov	r1, sp
    movs	r0, #0
    strb	r0, [r1, #10]
    ldr	r2, =0x0000200B
    movs	r0, #4
    movs	r1, #3
    mov	r3, sp
    bl	F_080E03B8
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #1]
    lsl	r0, r0, #26
    lsr	r0, r0, #27
    movs	r2, #10
    cmp	r5, r0
    bne	.L_skip_3
    movs	r2, #6
.L_skip_3:
    movs	r0, #4
    movs	r1, #3
    mov	r3, sp
    bl	F_080E03B8
    lsl	r4, r5, #2
    add	r4, r4, r5
    lsl	r4, r4, #2
    movs	r1, #161
    lsl	r1, r1, #1
    add	r4, r4, r1
    lsl	r0, r4, #5
    ldr	r2, =VRAM + 0x8000
    add	r0, r0, r2
    movs	r1, #0
    bl	F_080E0A84
    ldr	r3, =CardListScreen + 0x800
    lsl	r0, r5, #7
    movs	r1, #128
    lsl	r1, r1, #1
    add	r0, r0, r1
    add	r3, r0, r3
    movs	r0, #9
.L_loop:
    strh	r4, [r3, #0]
    add	r4, #1
    add	r3, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop
    add	r3, #44
    movs	r0, #9
.L_loop_2:
    strh	r4, [r3, #0]
    add	r4, #1
    add	r3, #2
    sub	r0, #1
    cmp	r0, #0
    bge	.L_loop_2
    add	sp, #20
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
