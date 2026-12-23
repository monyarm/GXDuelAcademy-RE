.file "runDuelResultScreen.S"
.thumb
RunDuelResultScreen:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #8
    movs	r0, #74
    eor	r1, r0
    neg	r0, r1
    orr	r0, r1
    lsr	r5, r0, #31
    ldr	r0, =SysState
    movs	r1, #253
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    movs	r1, #23
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #18
    movs	r1, #6
    bl	__umodsi3
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    add	r3, r0, #0
    cmp	r1, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =result_banner_palettes
    mov	r2, r9
    lsl	r4, r2, #2
.L_skip_6:
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =result_banner_images
    add	r4, r4, r1
    ldr	r2, [r4, #0]
    lsl	r1, r5, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #16
    movs	r3, #8
.L_skip_3:
    bl	LoadTiles2D
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_9
    add	r0, r2, #0
    add	r0, #10
    lsl	r0, r0, #12
    mov	r8, r0
    movs	r4, #128
    lsl	r4, r4, #2
    movs	r6, #56
    movs	r5, #1
.L_loop:
    movs	r0, #128
    lsl	r0, r0, #14
    orr	r0, r6
    mov	r2, r8
    orr	r2, r4
    ldr	r3, =DuelFieldState
    ldrh	r7, [r3, #6]
    lsl	r1, r7, #4
    add	r3, r7, #0
    add	r1, r1, r3
    lsl	r1, r1, #1
    movs	r7, #160
    lsl	r7, r7, #3
    add	r3, r7, #0
    sub	r3, r3, r1
    lsl	r3, r3, #16
    movs	r1, #128
    lsl	r1, r1, #1
    orr	r3, r1
    movs	r1, #192
    bl	AddScaledOamEntry
    add	r4, #8
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    add	r0, r2, #0
    add	r0, #10
    lsl	r0, r0, #12
    mov	r8, r0
    movs	r4, #128
    lsl	r4, r4, #2
    movs	r6, #56
    movs	r5, #1
.L_skip_4:
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #6]
    lsl	r0, r1, #18
    movs	r2, #212
    lsl	r2, r2, #17
    add	r0, r0, r2
    orr	r0, r6
    mov	r2, r8
    orr	r2, r4
    lsr	r1, r1, #2
    ldr	r3, =0x01000100
    cmp	r1, #8
    bne	.L_skip_11
    ldr	r3, =0x01200100
.L_skip_11:
    movs	r1, #192
    bl	AddScaledOamEntry
    add	r4, #8
    add	r6, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_skip_4
.L_skip_10:
    mov	r3, r9
    cmp	r3, #0
    beq	.L_skip_12
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsr	r0, r0, #2
    cmp	r0, #8
    bne	.L_skip_13
.L_skip_7:
    movs	r0, #22
    bl	PlaySfx
    b	.L_skip_13
    .ltorg
.L_skip_12:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsr	r0, r0, #2
    cmp	r0, #8
    bne	.L_skip_13
    movs	r0, #23
    bl	PlaySfx
.L_skip_13:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #6]
    add	r0, #1
    strh	r0, [r1, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #32
    bhi	.L_skip_14
    b	.L_skip_15
.L_skip_14:
    movs	r0, #0
    strh	r0, [r1, #6]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_15
    .ltorg
.L_case_3:
    mov	r7, r9
    cmp	r7, #0
    beq	.L_skip_16
    movs	r5, #0
    add	r0, r2, #0
    add	r0, #10
    lsl	r0, r0, #12
    mov	r8, r0
    movs	r7, #56
    movs	r6, #128
    lsl	r6, r6, #2
.L_loop_2:
    movs	r4, #128
    lsl	r4, r4, #14
    orr	r4, r7
    mov	r2, r8
    orr	r2, r6
    ldr	r0, =DuelFieldState
    ldrh	r1, [r0, #6]
    lsr	r0, r1, #2
    cmp	r0, #4
    bhi	.L_skip_17
    lsl	r0, r1, #18
    movs	r1, #192
    lsl	r1, r1, #16
    add	r3, r0, r1
    movs	r0, #128
    lsl	r0, r0, #1
    orr	r3, r0
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r3, =0x01000100
.L_skip_18:
    add	r0, r4, #0
    movs	r1, #192
    bl	AddScaledOamEntry
    add	r7, #64
    add	r6, #8
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r5, #0
    add	r0, r2, #0
    add	r0, #10
    lsl	r0, r0, #12
    mov	r8, r0
    movs	r7, #56
    movs	r6, #128
    lsl	r6, r6, #2
.L_loop_3:
    ldr	r0, =DuelFieldState
    ldrh	r4, [r0, #6]
    lsr	r1, r4, #2
    movs	r0, #40
    sub	r0, r0, r1
    lsl	r0, r0, #16
    orr	r0, r7
    mov	r2, r8
    orr	r2, r6
    movs	r1, #136
    lsl	r1, r1, #1
    add	r3, r1, #0
    sub	r3, r3, r4
    lsl	r3, r3, #16
    sub	r1, #16
    orr	r3, r1
    movs	r1, #192
    bl	AddScaledOamEntry
    add	r7, #64
    add	r6, #8
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_3
.L_skip_19:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #6]
    add	r0, #1
    strh	r0, [r1, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #32
    bhi	.L_skip_20
    b	.L_skip_15
.L_skip_20:
    movs	r0, #0
    strh	r0, [r1, #6]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_15
    .ltorg
.L_case_4:
    movs	r5, #0
    add	r0, r2, #0
    add	r0, #10
    lsl	r6, r0, #12
    movs	r4, #56
.L_loop_4:
    movs	r0, #128
    lsl	r0, r0, #14
    orr	r0, r4
    lsl	r2, r5, #3
    movs	r3, #128
    lsl	r3, r3, #2
    add	r2, r2, r3
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #192
    bl	AddOamEntry
    add	r4, #64
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_4
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #6]
    add	r0, #1
    strh	r0, [r1, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #31
    bhi	.L_skip_21
    b	.L_skip_15
.L_skip_21:
    movs	r0, #0
    strh	r0, [r1, #6]
    ldr	r1, =REG_BLDCNT
    movs	r7, #253
    lsl	r7, r7, #6
    add	r0, r7, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #16
    strh	r0, [r1, #0]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_15
    .ltorg
.L_case_5:
    mov	r0, r9
    cmp	r0, #0
    beq	.L_skip_22
    movs	r5, #0
    add	r0, r2, #0
    add	r0, #10
    movs	r1, #152
    lsl	r1, r1, #3
    mov	r8, r1
    lsl	r7, r0, #12
    movs	r6, #24
    movs	r4, #128
    lsl	r4, r4, #2
.L_loop_5:
    add	r2, r7, #0
    orr	r2, r4
    ldr	r1, =DuelFieldState
    ldrh	r3, [r1, #6]
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #1
    asr	r0, r0, #2
    movs	r1, #128
    lsl	r1, r1, #1
    add	r3, r1, #0
    sub	r3, r3, r0
    lsl	r3, r3, #16
    add	r0, r1, #0
    orr	r3, r0
    add	r0, r6, #0
    mov	r1, r8
    bl	AddScaledOamEntry
    add	r6, #64
    add	r4, #8
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_5
    b	.L_skip_23
    .ltorg
.L_skip_22:
    add	r0, r2, #0
    add	r0, #10
    lsl	r7, r0, #12
    movs	r6, #128
    lsl	r6, r6, #2
    movs	r4, #24
    movs	r5, #1
.L_loop_6:
    add	r2, r7, #0
    orr	r2, r6
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsl	r3, r0, #18
    movs	r0, #128
    lsl	r0, r0, #17
    add	r3, r3, r0
    movs	r0, #128
    lsl	r0, r0, #1
    orr	r3, r0
    add	r0, r4, #0
    movs	r1, #152
    lsl	r1, r1, #3
    bl	AddScaledOamEntry
    add	r6, #8
    add	r4, #64
    sub	r5, #1
    cmp	r5, #0
    bge	.L_loop_6
.L_skip_23:
    ldr	r2, =REG_BLDALPHA
    ldr	r3, =DuelFieldState
    ldrh	r7, [r3, #6]
    lsr	r1, r7, #1
    movs	r0, #16
    sub	r0, r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    lsl	r1, r1, #24
    lsr	r1, r1, #16
    orr	r0, r1
    strh	r0, [r2, #0]
    ldrh	r0, [r3, #6]
    add	r0, #1
    strh	r0, [r3, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #32
    bls	.L_skip_15
    movs	r0, #0
    strh	r0, [r3, #6]
.L_skip_8:
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_skip_15
    .ltorg
.L_case_6:
    ldrb	r0, [r3, #14]
    add	r0, #1
    strb	r0, [r3, #14]
.L_skip_15:
    movs	r0, #0
    b	.L_return
.L_skip_2:
    bl	ClearScreenFade
    movs	r0, #1
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
