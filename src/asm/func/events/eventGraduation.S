.file "eventGraduation.S"
.thumb
@ Event opcode 56: graduation ending sequence.
EventGraduation:
    push	{r4, r5, lr}
    sub	sp, #24
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    ldr	r5, =UnkRam_03001800
    cmp	r0, #0
    bne	.L_skip
    strh	r0, [r5, #0]
    strh	r0, [r5, #2]
    movs	r3, #0
    movs	r4, #0
    add	r0, r5, #4
.L_loop:
    strh	r4, [r0, #0]
    add	r0, #2
    add	r3, #1
    cmp	r3, #7
    bls	.L_loop
    movs	r3, #170
    lsl	r3, r3, #1
    add	r1, r2, r3
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r5, #0]
    cmp	r0, #11
    bls	.L_skip_2
    b	.L_F_080A2A4A
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_130
    .word .L_case_174
    .word .L_case_204
    .word .L_case_234
    .word .L_case_254
    .word .L_case_2c8
    .word .L_case_2d8
    .word .L_case_2ea
    .word .L_case_304
.L_case:
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    b	.L_F_080A2A4A
.L_case_2:
    add	r1, sp, #8
    movs	r0, #0
    strh	r0, [r1, #0]
    movs	r0, #55
    bl	F_080A1EF0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_F_080A2A4A
.L_skip_3:
    b	.L_F_080A294A
.L_case_3:
    movs	r0, #177
    bl	ClearFlag
    movs	r0, #14
    bl	SetFlag
    ldr	r4, =SaveData
    ldr	r3, =0x00004EB8
    add	r2, r4, r3
    movs	r0, #1
    ldrb	r1, [r2, #0]
    orr	r1, r0
    strb	r1, [r2, #0]
    ldr	r1, =0x00004E60
    add	r2, r4, r1
    ldrb	r3, [r2, #0]
    orr	r0, r3
    movs	r1, #4
    orr	r0, r1
    strb	r0, [r2, #0]
    movs	r0, #2
    bl	SetFlag
    bl	F_080E67A4
    ldr	r0, =SaveData_room
    add	r1, r4, r0
    ldr	r0, =~SaveData_room_MASK
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    movs	r0, #2
    bl	ClearFlag
    movs	r0, #79
    bl	ClearFlag
    movs	r3, #0
    movs	r1, #3
    neg	r1, r1
    ldr	r0, =SaveData_unk_4E9C
    add	r4, r4, r0
.L_loop_2:
    add	r0, r1, #0
    ldrb	r2, [r4, #0]
    and	r0, r2
    strb	r0, [r4, #0]
    add	r4, #4
    add	r3, #1
    cmp	r3, #25
    bls	.L_loop_2
    bl	UpdateHeadChecksum
    b	.L_F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_F_080A2784:
.L_case_130:
    ldr	r0, =str_save_game_data_ok
    movs	r1, #12
    bl	F_0809DB58
    ldr	r2, =UnkRam_03001980
    ldr	r0, [r2, #20]
    movs	r1, #4
    orr	r0, r1
    str	r0, [r2, #20]
    movs	r1, #160
    lsl	r1, r1, #19
    ldr	r3, =0x00007FFF
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r1, #128
    lsl	r1, r1, #19
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    strh	r0, [r1, #0]
.L_2784_loop:
    add	r1, #80
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    b	.L_F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_174:
    movs	r0, #0
    bl	RunTextBox
    ldr	r0, =SysState
    movs	r3, #232
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r0, #2
    beq	.L_2784_skip
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    b	.L_F_080A2A4A
    .ltorg
.L_2784_skip:
    ldr	r1, =REG_WININ
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00003F1F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #10
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00008898
    add	r0, r2, #0
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BLDCNT
    ldr	r3, =0x00003FEF
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #8
    strh	r0, [r1, #0]
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #2
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_204:
    ldr	r4, =UnkRam_03002EC0
    ldr	r1, =ScreenWork
    movs	r2, #240
    lsl	r2, r2, #2
    movs	r0, #24
    str	r0, [sp, #0]
    movs	r0, #4
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r3, #15
    bl	F_08000B14
    movs	r0, #0
    movs	r1, #120
    movs	r2, #136
    bl	F_08000C4C
    movs	r0, #0
    strh	r0, [r4, #36]
    b	.L_F_080A294A
    .ltorg
.L_case_234:
    bl	F_08000C7C
    ldr	r1, =UnkRam_03002EC0
    strh	r0, [r1, #36]
    movs	r2, #36
    ldrsh	r0, [r1, r2]
    cmp	r0, #2
    ble	.L_2784_skip_2
    b	.L_F_080A2A4A
.L_2784_skip_2:
    cmp	r0, #1
    bge	.L_2784_skip_3
    b	.L_F_080A2A4A
.L_2784_skip_3:
    b	.L_F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_254:
    movs	r3, #128
    lsl	r3, r3, #19
    ldrh	r1, [r3, #0]
    ldr	r0, =0x0000EFFF
    and	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =REG_WININ
    ldr	r1, =0x00003F3F
    add	r2, r1, #0
    strh	r2, [r0, #0]
    add	r0, #2
    strh	r2, [r0, #0]
    ldr	r1, =REG_WIN0H
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #160
    strh	r0, [r1, #0]
    ldrh	r1, [r3, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r3, #0]
    ldr	r0, =REG_BLDCNT
    strh	r2, [r0, #0]
    ldr	r1, =REG_BLDY
    movs	r0, #0
    strh	r0, [r1, #0]
    ldr	r0, =UnkRam_03002EC0
    movs	r2, #36
    ldrsh	r0, [r0, r2]
    cmp	r0, #1
    beq	.L_2784_skip_4
    cmp	r0, #2
    beq	.L_2784_skip_5
    b	.L_F_080A2A4A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_2784_skip_4:
    movs	r0, #8
    strh	r0, [r5, #0]
    b	.L_F_080A2A4A
.L_2784_skip_5:
    movs	r0, #9
    strh	r0, [r5, #0]
    b	.L_F_080A2A4A
.L_case_2c8:
    bl	IsHeadChecksumValid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_F_080A294A
    bl	WriteSaveData
    b	.L_F_080A294A
.L_case_2d8:
    movs	r0, #1
    bl	F_080F1368
    cmp	r0, #0
    beq	.L_2784_skip_6
    b	.L_F_080A2A4A
.L_2784_skip_6:
    bl	ClearScreenFade
    b	.L_F_080A294A
.L_case_2ea:
    movs	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    bne	.L_F_080A294A
    b	.L_F_080A2A4A
.L_F_080A294A:
    ldr	r1, =UnkRam_03001800
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_F_080A2A4A
    .ltorg
.L_case_304:
    bl	F_080EF25C
    ldr	r2, =REG_DMA0SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_2784_skip_7
.L_2784_loop_2:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_2784_loop_2
.L_2784_skip_7:
    ldr	r1, =REG_DMA0SAD
    ldrh	r2, [r1, #10]
    ldr	r0, =0x0000C5FF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r2, [r1, #10]
    ldr	r0, =0x00007FFF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r0, [r1, #10]
    ldr	r0, [r1, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    cmp	r0, #0
    bge	.L_2784_skip_8
.L_2784_loop_3:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_2784_loop_3
.L_2784_skip_8:
    ldr	r2, =REG_DMA1SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_2784_skip_9
.L_2784_loop_4:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_2784_loop_4
.L_2784_skip_9:
    ldr	r1, =REG_DMA1SAD
    ldrh	r2, [r1, #10]
    ldr	r0, =0x0000C5FF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r2, [r1, #10]
    ldr	r0, =0x00007FFF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r0, [r1, #10]
    ldr	r0, [r1, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    cmp	r0, #0
    bge	.L_2784_skip_10
.L_2784_loop_5:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_2784_loop_5
.L_2784_skip_10:
    ldr	r2, =REG_DMA2SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_2784_skip_11
.L_2784_loop_6:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_2784_loop_6
.L_2784_skip_11:
    ldr	r1, =REG_DMA2SAD
    ldrh	r2, [r1, #10]
    ldr	r0, =0x0000C5FF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r2, [r1, #10]
    ldr	r0, =0x00007FFF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r0, [r1, #10]
    ldr	r0, [r1, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    cmp	r0, #0
    bge	.L_2784_skip_12
.L_2784_loop_7:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_2784_loop_7
.L_2784_skip_12:
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_2784_skip_13
.L_2784_loop_8:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_2784_loop_8
.L_2784_skip_13:
    ldr	r1, =REG_DMA3SAD
    ldrh	r2, [r1, #10]
    ldr	r0, =0x0000C5FF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r2, [r1, #10]
    ldr	r0, =0x00007FFF
    and	r0, r2
    strh	r0, [r1, #10]
    ldrh	r0, [r1, #10]
    ldr	r0, [r1, #8]
    movs	r2, #128
    lsl	r2, r2, #24
    cmp	r0, #0
    bge	.L_2784_skip_14
.L_2784_loop_9:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_2784_loop_9
.L_2784_skip_14:
    movs	r0, #255
    bl	ResetAndRestart
.L_F_080A2A4A:
    movs	r0, #0
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
