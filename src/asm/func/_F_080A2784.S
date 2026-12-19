.file "_F_080A2784.S"
.thumb
F_080A2784:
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
.L_loop:
    add	r1, #80
    movs	r0, #63
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #0
    strh	r0, [r1, #0]
    b	F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    movs	r0, #0
    bl	F_08004768
    ldr	r0, =SysState
    movs	r3, #232
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    ldrh	r0, [r0, #28]
    cmp	r0, #2
    beq	.L_skip
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FDFF
    and	r0, r1
    strh	r0, [r2, #0]
    b	F_080A2A4A
    .ltorg
.L_skip:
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
    b	F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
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
    b	F_080A294A
    .ltorg
    bl	F_08000C7C
    ldr	r1, =UnkRam_03002EC0
    strh	r0, [r1, #36]
    movs	r2, #36
    ldrsh	r0, [r1, r2]
    cmp	r0, #2
    ble	.L_skip_2
    b	F_080A2A4A
.L_skip_2:
    cmp	r0, #1
    bge	.L_skip_3
    b	F_080A2A4A
.L_skip_3:
    b	F_080A294A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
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
    beq	.L_skip_4
    cmp	r0, #2
    beq	.L_skip_5
    b	F_080A2A4A
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #8
    strh	r0, [r5, #0]
    b	F_080A2A4A
.L_skip_5:
    movs	r0, #9
    strh	r0, [r5, #0]
    b	F_080A2A4A
    bl	IsHeadChecksumValid
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	F_080A294A
    bl	WriteSaveData
    b	F_080A294A
    movs	r0, #1
    bl	F_080F1368
    cmp	r0, #0
    beq	.L_skip_6
    b	F_080A2A4A
.L_skip_6:
    bl	ClearScreenFade
    b	F_080A294A
    movs	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    bne	F_080A294A
    b	F_080A2A4A
F_080A294A:
    ldr	r1, =UnkRam_03001800
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	F_080A2A4A
    .ltorg
    bl	F_080EF25C
    ldr	r2, =REG_DMA0SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_7
.L_loop_2:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_2
.L_skip_7:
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
    bge	.L_skip_8
.L_loop_3:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_3
.L_skip_8:
    ldr	r2, =REG_DMA1SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_9
.L_loop_4:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_4
.L_skip_9:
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
    bge	.L_skip_10
.L_loop_5:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_5
.L_skip_10:
    ldr	r2, =REG_DMA2SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_11
.L_loop_6:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_6
.L_skip_11:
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
    bge	.L_skip_12
.L_loop_7:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_7
.L_skip_12:
    ldr	r2, =REG_DMA3SAD
    ldr	r0, [r2, #8]
    movs	r1, #128
    lsl	r1, r1, #24
    cmp	r0, #0
    bge	.L_skip_13
.L_loop_8:
    ldr	r0, [r2, #8]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_8
.L_skip_13:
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
    bge	.L_skip_14
.L_loop_9:
    ldr	r0, [r1, #8]
    and	r0, r2
    cmp	r0, #0
    bne	.L_loop_9
.L_skip_14:
    movs	r0, #255
    bl	ResetAndRestart
F_080A2A4A:
    movs	r0, #0
    add	sp, #24
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .ltorg
