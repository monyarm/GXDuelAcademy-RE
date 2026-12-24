.file "_F_080E8E2C.S"
.thumb
F_080E8E2C:
    push	{r4, r5, lr}
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #8]
    cmp	r0, #0
    bne	.L_skip
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #1
    strh	r0, [r2, #22]
.L_skip:
    bl	F_080E84C0
    ldr	r4, =ScreenWork
    ldrh	r0, [r4, #22]
    cmp	r0, #0
    beq	.L_skip_2
    bl	ShowTitleMenuOverWhite
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrh	r0, [r4, #8]
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    ldrh	r0, [r4, #10]
    cmp	r0, #6
    bhi	.L_skip_5
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_2
.L_case:
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #12]
    add	r1, r0, #1
    strh	r1, [r2, #12]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #192
    bls	.L_skip_6
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    movs	r0, #2
    bl	FadeOutToWhite
    cmp	r0, #0
    beq	.L_skip_6
    bl	SetScreenWhite
    ldr	r1, =REG_BG2VOFS
    movs	r0, #30
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #192
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =ScreenWork
    ldrh	r0, [r1, #10]
    add	r0, #1
    strh	r0, [r1, #10]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    movs	r0, #1
    bl	FadeInFromWhite
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_case_2
.L_case_5:
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #12]
    add	r1, r0, #1
    strh	r1, [r2, #12]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #128
    bls	.L_skip_6
    ldr	r1, =REG_BG3VOFS
    movs	r3, #176
    lsl	r3, r3, #1
    add	r0, r3, #0
    strh	r0, [r1, #0]
    b	.L_skip_7
    .ltorg
.L_case_2:
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #12]
    add	r1, r0, #1
    strh	r1, [r2, #12]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #32
    bls	.L_skip_6
.L_skip_7:
    movs	r0, #0
    strh	r0, [r2, #12]
    ldrh	r0, [r2, #10]
    add	r0, #1
    strh	r0, [r2, #10]
.L_skip_6:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #1
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    strh	r0, [r4, #8]
    ldrh	r0, [r4, #0]
    cmp	r0, #1
    bne	.L_skip_8
    add	r2, r4, #0
    add	r2, #28
    ldr	r5, =rom_game_code + 0x2
    ldrh	r1, [r5, #0]
    lsr	r0, r1, #8
    movs	r1, #6
    cmp	r0, #74
    bne	.L_skip_9
    movs	r1, #2
.L_skip_9:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r4, #0
    add	r2, #48
    ldrh	r5, [r5, #0]
    lsr	r0, r5, #8
    movs	r1, #7
    cmp	r0, #74
    bne	.L_skip_10
    movs	r1, #3
.L_skip_10:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    add	r2, r4, #0
    add	r2, #28
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #5
    cmp	r0, #74
    bne	.L_skip_12
    movs	r1, #1
.L_skip_12:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_11:
    ldr	r1, =ScreenWork
    movs	r0, #0
    strh	r0, [r1, #12]
    movs	r0, #18
    bl	PlayMusic
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
