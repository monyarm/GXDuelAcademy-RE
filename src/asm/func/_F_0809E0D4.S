.file "_F_0809E0D4.S"
.thumb
F_0809E0D4:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    movs	r1, #100
    bl	BiosDiv
    add	r5, r0, #0
    add	r0, r4, #0
    movs	r1, #100
    bl	BiosMod
    add	r1, r0, #0
    cmp	r5, #0
    bgt	.L_skip
    movs	r5, #40
.L_skip:
    cmp	r1, #0
    bgt	.L_skip_2
    movs	r1, #16
.L_skip_2:
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r3, r0, r2
    ldrb	r2, [r3, #0]
    movs	r0, #64
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #64
    orr	r0, r2
    strb	r0, [r3, #0]
    ldr	r0, =UnkRam_030030D0
    strh	r5, [r0, #6]
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r4, =UnkRam_030030D0
    ldrh	r0, [r4, #6]
    sub	r0, #1
    strh	r0, [r4, #6]
    movs	r2, #6
    ldrsh	r0, [r4, r2]
    mul	r0, r1
    add	r1, r5, #0
    bl	BiosDiv
    add	r5, r0, #0
    movs	r1, #6
    ldrsh	r0, [r4, r1]
    movs	r1, #4
    bl	BiosMod
    cmp	r0, #1
    beq	.L_skip_5
    cmp	r0, #1
    bcc	.L_skip_6
    cmp	r0, #2
    beq	.L_skip_6
    cmp	r0, #3
    beq	.L_skip_7
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    add	r6, r5, #0
    b	.L_skip_8
.L_skip_6:
    movs	r6, #0
    b	.L_skip_8
.L_skip_7:
    neg	r6, r5
.L_skip_8:
    ldr	r1, =RoomState
    strh	r6, [r1, #6]
    ldr	r0, =UnkRam_030030D0
    movs	r2, #6
    ldrsh	r0, [r0, r2]
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
