.file "renderRoomMenu.S"
.thumb
RenderRoomMenu:
    push	{r4, r5, r6, lr}
    sub	sp, #8
    ldr	r4, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r6, #1
    add	r0, r6, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #79
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r5, #0
    cmp	r0, #1
    bne	.L_skip_3
    movs	r5, #2
.L_skip_3:
    ldr	r0, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    cmp	r2, #0
    bne	.L_skip_4
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r4, r1
    strh	r2, [r0, #0]
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #82
    bl	GetFlag
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_6
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r4, r2
    strh	r6, [r0, #0]
    b	.L_skip_5
.L_skip_6:
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #2
    strh	r0, [r1, #0]
.L_skip_5:
    ldr	r4, =UnkRam_03002EC0
    ldr	r1, =ScreenWork
    movs	r2, #240
    lsl	r2, r2, #2
    movs	r0, #24
    str	r0, [sp, #0]
    movs	r0, #4
    orr	r5, r0
    str	r5, [sp, #4]
    add	r0, r4, #0
    movs	r3, #15
    bl	F_08000B14
    ldr	r1, =room_menu_lengths
    ldr	r5, =RoomState
    movs	r2, #164
    lsl	r2, r2, #1
    add	r0, r5, r2
    ldrh	r2, [r0, #0]
    add	r1, r2, r1
    ldrb	r0, [r1, #0]
    lsl	r2, r2, #4
    ldr	r1, =D_097EDACC
    add	r2, r2, r1
    movs	r1, #120
    str	r1, [sp, #0]
    movs	r1, #80
    str	r1, [sp, #4]
    movs	r1, #0
    movs	r3, #0
    bl	F_08000BFC
.L_loop:
    movs	r3, #0
    movs	r0, #20
    strh	r0, [r4, #38]
    ldr	r1, =REG_WININ
    ldr	r4, =0x00003F3F
    add	r0, r4, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r2, =0x00003F1F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    sub	r1, #10
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r4, =0x00005050
    add	r0, r4, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r4, #128
    lsl	r4, r4, #6
    add	r1, r4, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003FC8
    add	r0, r2, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_BLDY
    strh	r3, [r0, #0]
    movs	r4, #170
    lsl	r4, r4, #1
    add	r1, r5, r4
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r6, =UnkRam_03002EC0
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    ldrh	r4, [r6, #38]
    sub	r0, r4, r0
    strh	r0, [r6, #38]
    add	r1, r0, #0
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_8
    movs	r1, #0
.L_skip_8:
    strh	r1, [r6, #38]
    movs	r1, #38
    ldrsh	r0, [r6, r1]
    lsl	r0, r0, #3
    movs	r1, #20
    bl	Div
    add	r4, r0, #0
    movs	r5, #8
    sub	r4, r5, r4
    movs	r2, #38
    ldrsh	r0, [r6, r2]
    lsl	r0, r0, #3
    movs	r1, #20
    bl	Div
    sub	r5, r5, r0
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    ldr	r2, =REG_WIN0V
    add	r1, r4, #0
    add	r1, #88
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #88
    sub	r0, r0, r4
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =REG_BLDY
    strh	r5, [r0, #0]
    movs	r4, #38
    ldrsh	r0, [r6, r4]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    movs	r0, #1
.L_skip_7:
    add	sp, #8
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
