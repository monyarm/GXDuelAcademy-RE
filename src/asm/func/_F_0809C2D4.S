.file "_F_0809C2D4.S"
.thumb
F_0809C2D4:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldrh	r3, [r0, #0]
    lsl	r2, r3, #16
    lsr	r1, r2, #30
    sub	r5, r1, #1
    lsr	r6, r2, #24
    movs	r1, #15
    and	r6, r1
    movs	r1, #255
    add	r2, r1, #0
    and	r2, r3
    ldrh	r0, [r0, #2]
    lsr	r7, r0, #8
    and	r1, r0
    sub	r3, r1, #1
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r0, r1
    ldrb	r1, [r4, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r1, =UnkRam_03002EF0
    movs	r0, #172
    mul	r0, r5
    add	r0, r0, r1
    ldrh	r0, [r0, #12]
    cmp	r0, #0
    beq	.L_skip
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    bl	F_08001990
    b	.L_skip_2
    .ltorg
.L_skip:
    lsl	r0, r5, #16
    lsr	r4, r0, #16
    add	r1, r2, #0
    add	r2, r7, #0
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r0, =UnkRam_0203B610
    str	r0, [sp, #0]
    add	r0, r4, #0
    bl	F_08001518
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r1, =UnkRam_03002EF0
    lsl	r0, r5, #2
    add	r0, r0, r5
    lsl	r0, r0, #2
    add	r2, r0, r1
    ldr	r1, =table_17D6F8C
    lsl	r0, r6, #1
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    movs	r3, #220
    lsl	r3, r3, #1
    add	r0, r2, r3
    strh	r1, [r0, #0]
    movs	r0, #221
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #88
    strh	r0, [r1, #0]
    add	r0, r4, #0
    movs	r1, #1
    bl	F_080014B0
    add	r0, r4, #0
    movs	r1, #1
    bl	F_08001A08
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_3:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
