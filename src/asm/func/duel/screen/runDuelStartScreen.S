.file "runDuelStartScreen.S"
.thumb
RunDuelStartScreen:
    push	{r4, r5, r6, lr}
    ldr	r6, =DuelState
    ldrb	r5, [r6, #14]
    cmp	r5, #1
    beq	.L_skip
    cmp	r5, #1
    bgt	.L_skip_2
    cmp	r5, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r5, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_duel_pal_0
    movs	r2, #96
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_text_duel
    movs	r2, #16
    movs	r3, #10
    bl	F_080E3D74
    ldr	r4, =DuelFieldState + 0x4C
    ldr	r1, =ui_duel_text_duel_layout
    ldr	r2, =UnkRam_0200000A
    add	r0, r4, #0
    movs	r3, #1
    bl	ObjAnimeInit
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #2
    strb	r1, [r4, #14]
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r0, r4, #0
    movs	r1, #0
    movs	r2, #0
    bl	ObjAnimeSetAnim
    ldr	r1, =REG_BLDCNT
    movs	r0, #206
    strh	r0, [r1, #0]
.L_loop_2:
    sub	r1, #16
    movs	r0, #240
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r2, =0x00004444
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r0, #31
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #63
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    sub	r4, #76
    movs	r0, #68
    strh	r0, [r4, #10]
    movs	r0, #120
    strh	r0, [r4, #12]
.L_loop_3:
    strh	r5, [r4, #14]
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r0, =DuelFieldState
    add	r1, r0, #0
    add	r1, #89
    ldrb	r1, [r1, #0]
    add	r4, r0, #0
    cmp	r1, #14
    bhi	.L_case_7
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_7
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
    .word .L_case_8
.L_case:
    ldr	r1, =REG_BLDY
    add	r0, r4, #0
    add	r0, #89
    ldrb	r0, [r0, #0]
    add	r0, #1
    lsl	r0, r0, #1
    strh	r0, [r1, #0]
    b	.L_case_7
    .ltorg
.L_case_2:
    ldr	r0, =REG_WIN0V
    ldrb	r1, [r4, #10]
    add	r2, r1, #3
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    sub	r1, #3
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =REG_WIN0V
    ldrb	r1, [r4, #10]
    add	r2, r1, #6
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    sub	r1, #6
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r0, =REG_WIN0V
    ldrb	r1, [r4, #10]
    add	r2, r1, #0
    add	r2, #8
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    sub	r1, #8
    b	.L_skip_13
    .ltorg
.L_case_5:
    ldr	r0, =REG_WIN0V
    ldrb	r1, [r4, #10]
.L_skip_8:
    add	r2, r1, #0
    add	r2, #16
.L_skip_9:
    lsl	r2, r2, #24
    lsr	r2, r2, #24
.L_skip_10:
    sub	r1, #16
.L_skip_13:
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r2, r1
    strh	r2, [r0, #0]
    b	.L_case_7
    .ltorg
.L_case_6:
    ldrh	r0, [r4, #14]
    cmp	r0, #0
    bne	.L_case_7
    movs	r0, #16
    bl	PlaySfx
    ldrh	r0, [r4, #14]
    add	r0, #1
    strh	r0, [r4, #14]
    b	.L_case_7
.L_case_8:
    ldr	r2, =REG_BLDY
    add	r0, r4, #0
    add	r0, #89
    ldrb	r1, [r0, #0]
.L_skip_11:
    sub	r1, #10
    lsl	r1, r1, #1
    movs	r0, #8
    sub	r0, r0, r1
    strh	r0, [r2, #0]
.L_case_7:
    ldr	r4, =DuelFieldState + 0x4C
    movs	r1, #208
    lsl	r1, r1, #14
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	ObjAnimeDraw
    add	r0, r4, #0
    bl	ObjAnimeUpdate
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_14
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
.L_skip_12:
    strb	r0, [r1, #14]
    b	.L_skip_14
    .ltorg
.L_skip_6:
    ldr	r0, =REG_BLDCNT
    movs	r1, #0
    strh	r1, [r0, #0]
    add	r0, #4
    strh	r1, [r0, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000DFFF
    and	r0, r1
    strh	r0, [r2, #0]
.L_skip_7:
    ldrb	r0, [r6, #14]
    add	r0, #1
    strb	r0, [r6, #14]
.L_skip_14:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
