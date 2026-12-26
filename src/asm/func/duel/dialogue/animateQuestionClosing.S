.file "animateQuestionClosing.S"
.thumb
AnimateQuestionClosing:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    movs	r7, #16
    ldr	r1, =DuelFieldState
    ldrh	r2, [r1, #2]
    lsl	r0, r2, #23
    lsr	r5, r0, #24
    add	r4, r1, #0
    cmp	r5, #0
    beq	.L_skip
    cmp	r5, #1
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    bl	DrawQuestionSprites
    ldr	r0, =PromptState
    ldr	r1, =PromptState_kind
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_4
    ldrh	r0, [r4, #6]
    add	r0, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #23
    bhi	.L_skip_5
    b	.L_skip_3
.L_skip_5:
    ldr	r1, =SaveData
    movs	r0, #24
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_6
    ldr	r0, [r4, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    movs	r1, #224
    lsl	r1, r1, #4
    orr	r0, r1
    str	r0, [r4, #0]
.L_skip_6:
    ldrh	r2, [r4, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
    strh	r5, [r4, #6]
    b	.L_skip_3
    .ltorg
.L_skip_4:
    ldrh	r2, [r4, #2]
    lsl	r1, r2, #23
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFFE01
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #2]
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, [r4, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    cmp	r0, #7
    bls	.L_skip_7
    b	.L_skip_8
.L_skip_7:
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
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
.L_case_8:
    ldr	r0, =0x0000FFDF
    ldrh	r2, [r4, #4]
    and	r0, r2
    movs	r3, #0
    strh	r0, [r4, #4]
    ldrh	r2, [r4, #28]
    lsl	r0, r2, #20
    lsr	r0, r0, #20
    ldr	r1, =0x00000F7F
    and	r1, r0
    ldr	r0, =~DuelFieldState_unk_1C_0_MASK
    and	r0, r2
    orr	r0, r1
    strh	r0, [r4, #28]
    ldr	r0, [r4, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    str	r0, [r4, #0]
    ldr	r0, =0xFFFFFE01
    ldrh	r1, [r4, #2]
    and	r0, r1
    strh	r0, [r4, #2]
    strh	r3, [r4, #6]
    movs	r0, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    .hword 0x4E23
    ldrh	r0, [r6, #6]
    add	r0, #104
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_unk_805
    add	r5, r5, r2
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #1
    bl	F_08095898
    movs	r0, #128
    ldrh	r1, [r6, #6]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #11
    str	r2, [sp, #0]
    movs	r2, #1
    bl	F_08095898
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #7
    str	r0, [sp, #0]
    movs	r0, #112
    add	r1, r4, #0
    movs	r2, #2
    bl	F_08095898
    ldrh	r0, [r6, #6]
    cmp	r0, #7
    bls	.L_skip_10
    movs	r0, #0
    strh	r0, [r6, #6]
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =0xFFFE01FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_8
    strh	r0, [r4, #10]
    lsl	r2, r0, #8
    .ltorg
.L_skip_10:
    add	r0, r0, r7
    strh	r0, [r6, #6]
    b	.L_skip_8
.L_case_6:
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #6]
    add	r0, #88
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_unk_805
    add	r5, r5, r2
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #2
    bl	F_08095898
    movs	r0, #136
    ldrh	r6, [r6, #6]
    sub	r0, r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #10
    str	r2, [sp, #0]
    movs	r2, #2
    bl	F_08095898
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #7
    str	r0, [sp, #0]
    b	.L_skip_11
    .ltorg
.L_case_5:
    ldr	r6, =DuelFieldState
    ldrh	r0, [r6, #6]
    add	r0, #72
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_unk_805
    add	r5, r5, r1
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #136
    ldrh	r6, [r6, #6]
    sub	r0, r0, r6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #8
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    movs	r0, #7
    str	r0, [sp, #0]
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r2, =DuelFieldState
    mov	r8, r2
    ldrh	r0, [r2, #6]
    add	r0, #56
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_unk_805
    add	r5, r5, r1
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #152
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #8
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #88
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r6, #7
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r0, =DuelFieldState
    mov	r8, r0
    ldrh	r0, [r0, #6]
    add	r0, #40
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_unk_805
    add	r5, r5, r1
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #168
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #8
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #72
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #136
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #4
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r0, =DuelFieldState
    mov	r8, r0
    ldrh	r0, [r0, #6]
    add	r0, #24
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_unk_805
    add	r5, r5, r1
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #184
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #8
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #56
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #152
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #88
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
.L_skip_12:
    str	r6, [sp, #0]
    movs	r2, #2
    bl	F_08095898
    movs	r0, #136
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #2
.L_skip_13:
    bl	F_08095898
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    str	r6, [sp, #0]
.L_skip_11:
    movs	r0, #104
    add	r1, r4, #0
    movs	r2, #4
    bl	F_08095898
    b	.L_skip_8
    .ltorg
.L_case:
    ldr	r0, =DuelFieldState
    mov	r8, r0
    ldrh	r0, [r0, #6]
    add	r0, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_unk_805
    add	r5, r5, r1
    ldrb	r3, [r5, #0]
    movs	r4, #128
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #6
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #200
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r2, #8
    str	r2, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #40
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #168
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #72
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    movs	r0, #136
    mov	r2, r8
    ldrh	r2, [r2, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrb	r3, [r5, #0]
    sub	r1, r4, r3
    lsr	r2, r1, #31
    add	r1, r1, r2
    asr	r1, r1, #1
    add	r1, #8
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    str	r6, [sp, #0]
    movs	r2, #4
    bl	F_08095898
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    str	r6, [sp, #0]
    movs	r0, #104
    add	r1, r4, #0
    movs	r2, #4
    bl	F_08095898
.L_skip_8:
    ldr	r2, =DuelFieldState
    ldr	r3, [r2, #0]
    lsl	r1, r3, #15
    lsr	r0, r1, #24
    cmp	r0, #5
    bhi	.L_skip_3
    ldrh	r0, [r2, #6]
    cmp	r0, #15
    bls	.L_skip_14
    strh	r7, [r2, #6]
    lsr	r0, r1, #24
    add	r0, #1
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #9
    ldr	r1, =~DuelFieldState_step_MASK
    and	r1, r3
    orr	r1, r0
    str	r1, [r2, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    add	r0, r0, r7
    strh	r0, [r2, #6]
.L_skip_3:
    movs	r0, #0
.L_skip_9:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
