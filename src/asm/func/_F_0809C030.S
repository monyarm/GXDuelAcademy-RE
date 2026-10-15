.file "_F_0809C030.S"
.thumb
    push	{lr}
    movs	r0, #0
    bl	F_08001990
    movs	r0, #1
    bl	F_08001990
    pop	{r0}
    bx	r0
    .hword 0x0000
    push	{r4, r5, lr}
    add	r4, r0, #0
    movs	r1, #10
    bl	BiosDiv
    add	r5, r0, #0
    add	r0, r4, #0
    movs	r1, #10
    bl	BiosMod
    add	r1, r0, #0
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r3, r0, r2
    ldrb	r2, [r3, #0]
    movs	r0, #64
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #64
    orr	r0, r2
    strb	r0, [r3, #0]
    movs	r2, #0
    ldr	r3, =UnkRam_03002EF0
    lsl	r1, r1, #16
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_loop:
    add	r2, #1
.L_skip_2:
    cmp	r2, #1
    bhi	.L_skip_3
    movs	r0, #172
    mul	r0, r2
    add	r0, r0, r3
    ldrh	r0, [r0, #12]
    cmp	r0, r5
    bne	.L_loop
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #16
    ldr	r2, =UnkRam_0203B610
    bl	F_0800169C
.L_skip_3:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #65
    neg	r0, r0
    and	r0, r2
    strb	r0, [r3, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
