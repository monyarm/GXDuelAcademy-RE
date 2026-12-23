.file "eventLoseDp.S"
.thumb
@ Event opcode 19: subtracts DP with the "Lost %d DP!" message.
EventLoseDp:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    ldr	r1, =0x00002710
    ldrh	r2, [r0, #0]
    mul	r1, r2
    ldrh	r0, [r0, #2]
    add	r4, r0, r1
    movs	r7, #0
    ldr	r6, =UnkRam_0203B610
    ldr	r0, =SaveData
    ldr	r1, =DuelPoints - SaveData
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    cmp	r4, r0
    bls	.L_skip
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip
    movs	r0, #1
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =RoomState
    movs	r2, #170
    lsl	r2, r2, #1
    add	r5, r0, r2
    movs	r0, #2
    ldrb	r1, [r5, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r1, =str_lost_2_6_d_7_7
    str	r0, [sp, #0]
    add	r0, r6, #0
    add	r2, r4, #0
    movs	r3, #0
    bl	F_080E2048
    add	r0, r6, #0
    movs	r1, #12
    bl	StartMessage
    movs	r0, #2
    ldrb	r2, [r5, #0]
    orr	r0, r2
    strb	r0, [r5, #0]
.L_skip_3:
    bl	RunMessage
    cmp	r0, #5
    bne	.L_skip_4
    add	r0, r4, #0
    bl	DecrementDP
    movs	r7, #1
.L_skip_4:
    add	r0, r7, #0
.L_skip_2:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
