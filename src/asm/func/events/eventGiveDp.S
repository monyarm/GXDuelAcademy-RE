.file "eventGiveDp.S"
.thumb
EventGiveDp:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r1, =0x00002710
    ldrh	r2, [r0, #0]
    mul	r1, r2
    ldrh	r0, [r0, #2]
    add	r6, r0, r1
    movs	r5, #0
    ldr	r7, =UnkRam_0203B610
    ldr	r0, =RoomState
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r0, r1
    movs	r0, #2
    ldrb	r2, [r4, #0]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =str_gained_2_6_d_7_7
    str	r5, [sp, #0]
    add	r0, r7, #0
    add	r2, r6, #0
    movs	r3, #0
    bl	F_080E2048
    add	r0, r7, #0
    movs	r1, #12
    bl	F_0809DBA0
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip:
    bl	F_0809DBB4
    cmp	r0, #5
    bne	.L_skip_2
    add	r0, r6, #0
    bl	IncrementDP
    movs	r5, #1
.L_skip_2:
    add	r0, r5, #0
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
