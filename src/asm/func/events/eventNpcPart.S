.file "eventNpcPart.S"
.thumb
EventNpcPart:
    push	{r4, r5, r6, lr}
    ldrh	r1, [r0, #0]
    lsr	r6, r1, #8
    movs	r0, #255
    and	r0, r1
    sub	r5, r0, #1
    movs	r3, #1
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldrb	r2, [r1, #0]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #2
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    movs	r2, #0
    ldr	r4, =UnkRam_03002EF0
    lsl	r1, r5, #16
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
    add	r0, r0, r4
    ldrh	r0, [r0, #12]
    cmp	r0, r6
    bne	.L_loop
    lsl	r0, r2, #16
    lsr	r0, r0, #16
    lsr	r1, r1, #16
    ldr	r2, =UnkRam_0203B610
    bl	F_080017E8
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_3:
    add	r0, r3, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
