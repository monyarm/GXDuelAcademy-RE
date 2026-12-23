.file "runWinScreen.S"
.thumb
RunWinScreen:
.L_loop:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =DuelState
    ldrb	r1, [r0, #14]
    mov	sl, r0
    cmp	r1, #6
    bls	.L_skip
    b	.L_skip_2
.L_skip:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    ldr	r0, =OBJ_PLTT + 0x140
    ldr	r1, =ui_duel_text_win_pal_0
    movs	r2, #192
    bl	LoadDataInWordChuncks
    ldr	r0, =OBJ_VRAM + 0x4000
    ldr	r1, =ui_duel_text_win
    movs	r2, #16
.L_skip_3:
    movs	r3, #16
    bl	LoadTiles2D
    ldr	r1, =DuelFieldState
    movs	r0, #0
    strh	r0, [r1, #10]
    ldr	r1, =DuelState
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    movs	r0, #19
    bl	PlaySfx
.L_loop_2:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    mov	r1, sl
    ldrb	r0, [r1, #15]
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bls	.L_skip_6
    ldr	r5, =DuelFieldState
    ldrh	r4, [r5, #10]
    lsl	r0, r4, #7
    movs	r1, #18
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r6, =0x00220070
    ldr	r2, =0x000080C0
    mov	r8, r2
    add	r0, r4, #0
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #15
    sub	r2, r2, r0
    lsl	r2, r2, #12
    movs	r0, #192
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    add	r0, #128
    lsl	r0, r0, #16
    lsr	r3, r0, #16
.L_skip_5:
    orr	r3, r0
    add	r0, r6, #0
    mov	r1, r8
    bl	AddScaledOamEntry
    ldrh	r0, [r5, #10]
    add	r0, #1
    strh	r0, [r5, #10]
.L_skip_6:
    mov	r3, sl
    ldrb	r4, [r3, #15]
    lsl	r0, r4, #7
    movs	r1, #18
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r5, =0x00220038
    add	r0, r4, #0
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r2, #15
    sub	r2, r2, r0
    lsl	r2, r2, #12
    movs	r0, #128
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    add	r0, #128
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    orr	r3, r0
    add	r0, r5, #0
    movs	r1, #192
    bl	AddScaledOamEntry
    mov	r4, sl
    ldrb	r0, [r4, #15]
    add	r0, #1
    strb	r0, [r4, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #17
    bls	.L_loop_2
.L_skip_4:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    strb	r0, [r4, #15]
    movs	r0, #0
    strh	r0, [r1, #10]
    ldrb	r0, [r4, #14]
    add	r0, #1
    strb	r0, [r4, #14]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    mov	r1, sl
    ldrb	r0, [r1, #15]
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #4
    bls	.L_skip_7
    ldr	r5, =DuelFieldState
    ldrh	r4, [r5, #10]
    lsl	r0, r4, #7
    movs	r1, #18
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r6, =0x00220080
    add	r0, r4, #0
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r2, #15
    sub	r2, r2, r0
    lsl	r2, r2, #12
    movs	r0, #130
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    add	r0, #128
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    orr	r3, r0
    add	r0, r6, #0
    movs	r1, #192
    bl	AddScaledOamEntry
    ldrh	r0, [r5, #10]
    add	r0, #1
    strh	r0, [r5, #10]
.L_skip_7:
    mov	r2, sl
    ldrb	r4, [r2, #15]
    lsl	r0, r4, #7
    movs	r1, #18
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r5, =0x00220070
    ldr	r6, =0x000080C0
    add	r0, r4, #0
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r2, #15
    sub	r2, r2, r0
    lsl	r2, r2, #12
    movs	r0, #192
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    add	r0, #128
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    orr	r3, r0
    add	r0, r5, #0
    add	r1, r6, #0
    bl	AddScaledOamEntry
    ldr	r0, =0x00220038
    movs	r2, #162
    lsl	r2, r2, #8
    movs	r1, #192
    bl	AddOamEntry
    mov	r3, sl
    ldrb	r0, [r3, #15]
    add	r0, #1
    strb	r0, [r3, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #17
    bhi	.L_skip_8
    b	.L_loop_2
.L_skip_8:
    ldr	r1, =DuelFieldState
    ldrh	r0, [r1, #10]
    strb	r0, [r3, #15]
    movs	r0, #0
    strh	r0, [r1, #10]
    ldrb	r0, [r3, #14]
    add	r0, #1
    strb	r0, [r3, #14]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    mov	r0, sl
    ldrb	r4, [r0, #15]
    lsl	r0, r4, #7
    movs	r1, #18
    bl	__divsi3
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r5, =0x00220080
    add	r0, r4, #0
    movs	r1, #3
    bl	__udivsi3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r2, #15
    sub	r2, r2, r0
    lsl	r2, r2, #12
    movs	r0, #130
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r7, #0
    add	r0, #128
    lsl	r0, r0, #16
    lsr	r3, r0, #16
    orr	r3, r0
    add	r0, r5, #0
    movs	r1, #192
    bl	AddScaledOamEntry
    ldr	r0, =0x00220038
    movs	r2, #162
    lsl	r2, r2, #8
    movs	r1, #192
    bl	AddOamEntry
    ldr	r0, =0x00220070
    ldr	r1, =0x000080C0
    movs	r2, #163
    lsl	r2, r2, #8
    bl	AddOamEntry
    mov	r1, sl
    ldrb	r0, [r1, #15]
    add	r0, #1
    strb	r0, [r1, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #17
    bhi	.L_skip_9
    b	.L_loop_2
.L_skip_9:
    movs	r0, #0
    strb	r0, [r1, #15]
    ldrb	r0, [r1, #14]
    add	r0, #1
    strb	r0, [r1, #14]
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r0, =0x00220038
    movs	r2, #162
    lsl	r2, r2, #8
    movs	r1, #192
    bl	AddOamEntry
    ldr	r0, =0x00220070
    ldr	r1, =0x000080C0
    movs	r2, #163
    lsl	r2, r2, #8
    bl	AddOamEntry
    ldr	r0, =0x00220080
    ldr	r2, =0x0000A208
    movs	r1, #192
    bl	AddOamEntry
    ldr	r2, =DuelState
    ldrb	r0, [r2, #15]
    add	r0, #1
    strb	r0, [r2, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #48
    bhi	.L_skip_10
    b	.L_loop_2
.L_skip_10:
    ldr	r1, =REG_BLDCNT
    movs	r3, #253
    lsl	r3, r3, #6
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #16
    strh	r0, [r1, #0]
    movs	r0, #0
    strb	r0, [r2, #15]
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_loop_2
    .ltorg
.L_case_6:
    ldr	r4, =REG_BLDALPHA
    mov	r1, sl
    ldrb	r1, [r1, #15]
    lsl	r0, r1, #4
    movs	r1, #24
    bl	__divsi3
    movs	r1, #16
    sub	r1, r1, r0
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r0, #24
    lsr	r0, r0, #16
    orr	r1, r0
    strh	r1, [r4, #0]
    mov	r2, sl
    ldrb	r4, [r2, #15]
    lsl	r7, r4, #2
    lsl	r0, r4, #5
    movs	r1, #24
    bl	__divsi3
    add	r5, r0, #0
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    movs	r0, #134
    lsl	r0, r0, #2
    sub	r0, r0, r5
    ldr	r3, =0x02020000
    mov	r8, r3
    orr	r0, r3
    movs	r1, #152
    lsl	r1, r1, #3
    mov	r9, r1
    lsr	r4, r4, #2
    add	r4, #10
    lsl	r4, r4, #12
    movs	r1, #128
    lsl	r1, r1, #2
    orr	r4, r1
    movs	r2, #128
    lsl	r2, r2, #1
    add	r1, r2, #0
    sub	r1, r1, r7
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    orr	r6, r1
    mov	r1, r9
    add	r2, r4, #0
    add	r3, r6, #0
    bl	AddScaledOamEntry
    ldr	r0, =0x02020260
    ldr	r1, =0x000084C0
    mov	r3, sl
    ldrb	r3, [r3, #15]
    lsr	r2, r3, #2
    add	r2, #10
    lsl	r2, r2, #12
    movs	r3, #192
    lsl	r3, r3, #2
    orr	r2, r3
    add	r3, r6, #0
    bl	AddScaledOamEntry
    movs	r4, #152
    lsl	r4, r4, #2
    add	r5, r5, r4
    mov	r0, r8
    orr	r5, r0
    mov	r1, sl
    ldrb	r1, [r1, #15]
    lsr	r2, r1, #2
    add	r2, #10
    lsl	r2, r2, #12
    movs	r0, #130
    lsl	r0, r0, #2
    orr	r2, r0
    add	r0, r5, #0
    mov	r1, r9
    add	r3, r6, #0
    bl	AddScaledOamEntry
    mov	r2, sl
    ldrb	r0, [r2, #15]
    add	r0, #2
    strb	r0, [r2, #15]
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    cmp	r0, #24
    bhi	.L_skip_11
    b	.L_loop_2
.L_skip_11:
    ldrb	r0, [r2, #14]
    add	r0, #1
    strb	r0, [r2, #14]
    b	.L_loop_2
    .ltorg
.L_case_7:
    mov	r3, sl
    ldrb	r0, [r3, #14]
    add	r0, #1
    strb	r0, [r3, #14]
    b	.L_loop_2
.L_skip_2:
    bl	ClearScreenFade
    movs	r0, #1
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
