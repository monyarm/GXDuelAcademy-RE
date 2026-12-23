.file "_F_080814C8.S"
.thumb
F_080814C8:
    push	{r4, r5, lr}
    movs	r5, #0
    b	.L_skip
.L_loop:
    lsl	r0, r5, #1
    add	r1, #100
    add	r0, r0, r1
    ldrh	r4, [r0, #0]
    add	r0, r4, #0
    bl	PlaceToCursor
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	F_08080BE8
    lsl	r1, r0, #16
    lsr	r3, r1, #16
    lsr	r2, r0, #16
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #2
    movs	r0, #3
    and	r1, r0
    ldr	r0, =UnkRam_02028240
    ldrb	r0, [r0, #6]
    cmp	r0, #2
    beq	.L_skip_2
    cmp	r0, #2
    bgt	.L_skip_3
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip_3:
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_5
.L_skip_4:
    movs	r0, #128
    and	r4, r0
    cmp	r4, #0
    bne	.L_skip_5
    b	.L_skip_7
.L_skip_2:
    lsl	r0, r4, #24
    lsr	r0, r0, #24
    cmp	r0, #133
    beq	.L_skip_5
    movs	r0, #127
    and	r4, r0
    cmp	r4, #5
    bne	.L_skip_7
    add	r2, #32
.L_skip_7:
    sub	r0, r3, #7
    sub	r1, #12
    add	r1, r2, r1
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #64
    movs	r2, #153
    lsl	r2, r2, #3
    bl	AddOamEntry
    b	.L_skip_5
.L_skip_6:
    movs	r0, #128
    and	r4, r0
    cmp	r4, #0
    beq	.L_skip_5
    sub	r0, r3, #7
    sub	r1, #12
    add	r1, r2, r1
    lsl	r1, r1, #16
    orr	r0, r1
    movs	r1, #64
    movs	r2, #153
    lsl	r2, r2, #3
    bl	AddOamEntry
.L_skip_5:
    add	r5, #1
.L_skip:
    ldr	r1, =DuelFieldState
    add	r0, r1, #0
    add	r0, #98
    ldrb	r0, [r0, #0]
    cmp	r5, r0
    blt	.L_loop
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
