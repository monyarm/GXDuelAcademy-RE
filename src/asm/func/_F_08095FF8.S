.file "_F_08095FF8.S"
.thumb
F_08095FF8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #28]
    lsl	r1, r0, #20
    lsr	r1, r1, #20
    movs	r7, #128
    add	r0, r7, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r4, =PromptState
    ldr	r0, =PromptState_unk_805
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    sub	r0, r7, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    add	r0, #16
    lsl	r0, r0, #16
    movs	r5, #16
    orr	r0, r5
    ldr	r6, =0x000040C0
    movs	r2, #224
    lsl	r2, r2, #1
    add	r1, r6, #0
    bl	AddOamEntry8bpp
    ldrb	r4, [r4, #0]
    sub	r0, r7, r4
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    add	r0, #48
    lsl	r0, r0, #16
    orr	r0, r5
    movs	r2, #228
    lsl	r2, r2, #1
    add	r1, r6, #0
    bl	AddOamEntry8bpp
.L_skip:
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_801
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    cmp	r0, #7
    bls	.L_skip_2
    b	.L_case_6
.L_skip_2:
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r1, =DuelFieldState
    ldr	r0, =0x00000FFF
    ldrh	r3, [r1, #28]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_case_6
.L_skip_3:
    ldrb	r0, [r1, #27]
    add	r0, #18
    ldr	r3, =PromptState
    ldr	r4, =PromptState_unk_805
    add	r2, r3, r4
    movs	r1, #128
    ldrb	r2, [r2, #0]
    sub	r1, r1, r2
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    ldr	r2, =PromptState_unk_808
    add	r3, r3, r2
    ldrh	r2, [r3, #0]
    add	r2, #8
    add	r1, r1, r2
    lsl	r1, r1, #16
    orr	r0, r1
    ldr	r1, =SysState
    movs	r3, #254
    lsl	r3, r3, #1
    add	r1, r1, r3
    movs	r2, #12
    ldrh	r1, [r1, #0]
    and	r2, r1
    lsr	r2, r2, #2
    add	r2, #212
    movs	r1, #0
    bl	AddOamEntry
    b	.L_case_6
    .ltorg
.L_case_2:
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsr	r0, r0, #1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_case_6
.L_skip_4:
    ldr	r2, =PromptState
    ldr	r4, =PromptState_unk_805
    add	r1, r2, r4
    movs	r0, #128
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    ldr	r3, =PromptState_unk_814
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    lsl	r1, r1, #1
    add	r4, #3
    add	r2, r2, r4
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    add	r1, #8
    add	r0, r0, r1
    lsl	r0, r0, #16
    movs	r1, #24
    orr	r0, r1
    movs	r1, #0
    movs	r2, #183
    bl	AddOamEntry
    b	.L_case_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r2, =PromptState
    ldr	r0, =PromptState_unk_805
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    sub	r0, r0, r1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    ldr	r3, =PromptState_unk_808
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r1, #8
    add	r0, r0, r1
    lsl	r4, r0, #16
    movs	r0, #80
    orr	r4, r0
    ldr	r1, =PromptState_unk_814
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    beq	.L_skip_5
    add	r3, #8
    add	r5, r2, r3
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	GetCardFrame
    cmp	r0, #7
    beq	.L_skip_5
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #17
    lsr	r0, r0, #17
    bl	GetCardFrame
    movs	r1, #15
    and	r1, r0
    add	r1, #1
    lsl	r1, r1, #12
    movs	r0, #68
    orr	r1, r0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    movs	r2, #68
.L_skip_6:
    add	r0, r4, #0
    movs	r1, #64
    bl	AddOamEntry
    ldr	r2, =PromptState
    ldr	r3, =PromptState_unk_805
    add	r0, r2, r3
    movs	r3, #128
    ldrb	r0, [r0, #0]
    sub	r0, r3, r0
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    ldr	r4, =PromptState_unk_808
    add	r1, r2, r4
    ldrh	r1, [r1, #0]
    add	r1, #8
    add	r0, r0, r1
    lsl	r4, r0, #16
    movs	r0, #136
    orr	r4, r0
    ldr	r1, =PromptState_unk_814
    add	r0, r2, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_7
    ldr	r0, =0x00000811
    add	r1, r2, r0
    add	r0, r3, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    movs	r1, #129
    lsl	r1, r1, #4
    add	r5, r2, r1
    ldrh	r2, [r5, #0]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	GetCardFrame
    cmp	r0, #7
    beq	.L_skip_7
    ldrh	r5, [r5, #0]
    lsl	r0, r5, #17
    lsr	r0, r0, #17
    bl	GetCardFrame
    movs	r1, #15
    and	r1, r0
    add	r1, #1
    lsl	r1, r1, #12
    movs	r0, #132
    orr	r1, r0
    lsl	r1, r1, #16
    lsr	r2, r1, #16
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r2, =0x00002084
    b	.L_skip_9
    .ltorg
.L_skip_7:
    movs	r2, #132
.L_skip_9:
    add	r0, r4, #0
    movs	r1, #64
    bl	AddOamEntry
    ldr	r0, =DuelFieldState
    ldrh	r0, [r0, #6]
    lsr	r0, r0, #1
    movs	r1, #1
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_case_6
.L_skip_10:
    ldr	r2, =PromptState
    ldr	r3, =PromptState_unk_805
    add	r0, r2, r3
    movs	r3, #128
    ldrb	r0, [r0, #0]
    sub	r0, r3, r0
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    ldr	r4, =PromptState_unk_808
    add	r1, r2, r4
    ldrh	r1, [r1, #0]
    add	r0, r1, r0
    lsl	r1, r0, #16
    ldr	r0, =PromptState_unk_814
    add	r2, r2, r0
    ldrh	r0, [r2, #0]
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #72
    b	.L_skip_12
    .ltorg
.L_skip_11:
    add	r0, r3, #0
.L_skip_12:
    orr	r0, r1
    movs	r1, #128
    movs	r2, #64
    bl	AddOamEntry
    b	.L_case_6
.L_case_4:
    movs	r7, #1
    ldr	r1, =PromptState + PromptState_unk_814
    mov	r9, r1
.L_loop:
    movs	r2, #0
    mov	r8, r2
    sub	r6, r7, #1
    mov	r3, r9
    ldrh	r3, [r3, #0]
    cmp	r6, r3
    bne	.L_skip_13
    movs	r4, #1
    mov	r8, r4
.L_skip_13:
    add	r0, r6, #0
    movs	r1, #10
    bl	__modsi3
    add	r5, r0, #0
    lsl	r4, r5, #2
    add	r4, r4, r5
    lsl	r4, r4, #2
    sub	r4, r4, r5
    add	r4, #24
    add	r0, r6, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r1, r0, #3
    add	r1, r1, r0
    lsl	r1, r1, #17
    movs	r2, #224
    lsl	r2, r2, #14
    add	r1, r1, r2
    orr	r1, r4
    lsl	r5, r5, #1
    movs	r3, #224
    lsl	r3, r3, #2
    add	r5, r5, r3
    lsl	r0, r0, #6
    add	r5, r5, r0
    mov	r4, r8
    cmp	r4, #0
    beq	.L_skip_14
    movs	r0, #192
    lsl	r0, r0, #8
    b	.L_skip_15
    .ltorg
.L_skip_14:
    movs	r0, #176
    lsl	r0, r0, #8
.L_skip_15:
    orr	r5, r0
    lsl	r0, r5, #16
    lsr	r2, r0, #16
    add	r0, r1, #0
    movs	r1, #64
    bl	AddOamEntry
    add	r7, #1
    cmp	r7, #20
    ble	.L_loop
    ldr	r1, =type_ptr_table_main
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_814
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r0, #1
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #24
    movs	r1, #91
    bl	DrawTextBoxObjs
    b	.L_case_6
    .ltorg
.L_case_5:
    movs	r7, #1
    ldr	r3, =PromptState + PromptState_unk_814
    mov	sl, r3
    movs	r4, #32
    mov	r9, r4
.L_loop_2:
    movs	r0, #0
    mov	r8, r0
    sub	r5, r7, #1
    mov	r1, sl
    ldrh	r1, [r1, #0]
    cmp	r5, r1
    bne	.L_skip_16
    movs	r2, #1
    mov	r8, r2
.L_skip_16:
    movs	r6, #128
    lsl	r6, r6, #15
    mov	r3, r9
    orr	r6, r3
    add	r0, r5, #0
    movs	r1, #10
    bl	__modsi3
    add	r4, r0, #0
    lsl	r4, r4, #1
    movs	r0, #224
    lsl	r0, r0, #2
    add	r4, r4, r0
    add	r0, r5, #0
    movs	r1, #10
    bl	__divsi3
    lsl	r0, r0, #6
    add	r4, r4, r0
    mov	r1, r8
    cmp	r1, #0
    beq	.L_skip_17
    movs	r0, #192
    lsl	r0, r0, #8
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    movs	r0, #176
    lsl	r0, r0, #8
.L_skip_18:
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r2, r0, #16
    add	r0, r6, #0
    movs	r1, #64
    bl	AddOamEntry
    movs	r2, #32
    add	r9, r2
    add	r7, #1
    cmp	r7, #6
    ble	.L_loop_2
    ldr	r1, =type_ptr_table_main + 0x64
    ldr	r0, =PromptState
    ldr	r3, =PromptState_unk_814
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    add	r0, #1
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #32
    movs	r1, #82
    bl	DrawTextBoxObjs
.L_case_6:
    ldr	r0, =PromptState
    ldr	r4, =PromptState_unk_805
    add	r0, r0, r4
    ldrb	r2, [r0, #0]
    movs	r1, #128
    sub	r1, r1, r2
    lsr	r0, r1, #31
    add	r1, r1, r0
    asr	r1, r1, #1
    add	r1, #8
    movs	r0, #8
    bl	F_08095730
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
