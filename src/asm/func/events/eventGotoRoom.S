.file "eventGotoRoom.S"
.thumb
EventGotoRoom:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldrh	r4, [r0, #0]
    cmp	r4, #0
    bne	.L_skip
    bl	GetPlayerRoom
    add	r4, r0, #0
.L_skip:
    ldr	r5, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r2, r5, r0
    ldrb	r1, [r2, #0]
    movs	r0, #2
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_2
    strh	r6, [r5, #16]
    movs	r0, #2
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_2:
    ldrh	r0, [r5, #16]
    cmp	r0, #1
    beq	.L_skip_3
    cmp	r0, #1
    bgt	.L_skip_4
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #2
    beq	.L_skip_7
    cmp	r0, #3
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_5:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_9
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_10
    .ltorg
.L_skip_3:
    bl	F_0809BF5C
    bl	F_0809BF84
    ldr	r2, =SaveData
    ldr	r1, =SaveData_room
    add	r2, r2, r1
    ldr	r3, =SaveData_room_MASK
    add	r0, r3, #0
    add	r1, r4, #0
    and	r1, r0
    ldr	r0, =~SaveData_room_MASK
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r0, =UnkRam_03002EB8
    strh	r4, [r0, #4]
    bl	UpdateHeadChecksum
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_9
    bl	FadeScreenToBlack
    b	.L_skip_10
.L_skip_8:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_9
.L_skip_10:
    ldrh	r0, [r5, #16]
    add	r0, #1
    strh	r0, [r5, #16]
    b	.L_skip_9
    .ltorg
.L_skip_6:
    movs	r6, #1
.L_skip_9:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
