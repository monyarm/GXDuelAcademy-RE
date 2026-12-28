.file "animateQuestionOpening.S"
.thumb
AnimateQuestionOpening:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    movs	r7, #16
    ldr	r1, =DuelFieldState
    ldr	r0, [r1, #0]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    add	r2, r1, #0
    cmp	r0, #8
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
.L_case:
    ldr	r3, =DuelFieldState
    movs	r0, #32
    movs	r1, #0
    ldrh	r2, [r3, #4]
    orr	r0, r2
    strh	r0, [r3, #4]
    strh	r1, [r3, #6]
    ldr	r1, =SaveData
    movs	r0, #24
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #24
    bne	.L_skip_3
    ldr	r0, [r3, #0]
    ldr	r1, =~DuelFieldState_step_MASK
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r3, #0]
    movs	r0, #16
    strh	r0, [r3, #6]
.L_skip_3:
    ldr	r2, [r3, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r3, #0]
    b	.L_skip_2
    .ltorg
.L_case_2:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_box_height
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #3
    sub	r0, r1, #2
    cmp	r0, #3
    ble	.L_skip_4
    movs	r0, #4
    b	.L_skip_5
    .ltorg
.L_skip_4:
    sub	r0, r1, #2
.L_skip_5:
    strb	r0, [r2, #25]
    ldr	r4, =DuelFieldState
    ldrb	r1, [r4, #25]
    add	r1, #2
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    movs	r0, #6
    movs	r2, #6
    bl	LoadLifePointsFrame
    ldr	r2, [r4, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_2
    .ltorg
.L_case_3:
    ldr	r6, =DuelFieldState
    movs	r0, #112
    ldrh	r2, [r6, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_box_height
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
    movs	r2, #1
    bl	DrawQuestionBoxColumn
    ldrh	r0, [r6, #6]
    add	r0, #120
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
    bl	DrawQuestionBoxColumn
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
    bl	DrawQuestionBoxColumn
    ldrh	r0, [r6, #6]
    cmp	r0, #7
    bls	.L_skip_6
    ldr	r2, [r6, #0]
    lsl	r1, r2, #15
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r0, =~DuelFieldState_step_MASK
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_2
    .ltorg
.L_skip_6:
    add	r0, r0, r7
    strh	r0, [r6, #6]
    b	.L_skip_2
.L_case_4:
    ldr	r6, =DuelFieldState
    movs	r0, #104
    ldrh	r2, [r6, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_box_height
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
    movs	r2, #2
    bl	DrawQuestionBoxColumn
    ldrh	r0, [r6, #6]
    add	r0, #120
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
    bl	DrawQuestionBoxColumn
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
    b	.L_skip_7
    .ltorg
.L_case_5:
    ldr	r6, =DuelFieldState
    movs	r0, #88
    ldrh	r2, [r6, #6]
    sub	r0, r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r1, =PromptState_box_height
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
    bl	DrawQuestionBoxColumn
    ldrh	r0, [r6, #6]
    add	r0, #120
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
    bl	DrawQuestionBoxColumn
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
    b	.L_skip_7
    .ltorg
.L_case_6:
    ldr	r2, =DuelFieldState
    mov	r8, r2
    movs	r0, #72
    ldrh	r1, [r2, #6]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_box_height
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
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #136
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
    bl	DrawQuestionBoxColumn
    movs	r0, #104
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
    movs	r6, #7
    b	.L_skip_8
    .ltorg
.L_case_7:
    ldr	r2, =DuelFieldState
    mov	r8, r2
    movs	r0, #56
    ldrh	r1, [r2, #6]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_box_height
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
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #152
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
    bl	DrawQuestionBoxColumn
    movs	r0, #88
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
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #120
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
    b	.L_skip_9
    .ltorg
.L_case_8:
    ldr	r2, =DuelFieldState
    mov	r8, r2
    movs	r0, #40
    ldrh	r1, [r2, #6]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_box_height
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
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #168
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
    bl	DrawQuestionBoxColumn
    movs	r0, #72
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
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #136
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
    bl	DrawQuestionBoxColumn
    movs	r0, #104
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
.L_skip_8:
    str	r6, [sp, #0]
    movs	r2, #2
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #120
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
.L_skip_9:
    bl	DrawQuestionBoxColumn
    ldrb	r3, [r5, #0]
    sub	r4, r4, r3
    lsr	r0, r4, #31
    add	r4, r4, r0
    asr	r4, r4, #1
    add	r4, #8
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    str	r6, [sp, #0]
.L_skip_7:
    movs	r0, #104
    add	r1, r4, #0
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    b	.L_skip_2
    .ltorg
.L_case_9:
    ldr	r2, =DuelFieldState
    mov	r8, r2
    movs	r0, #24
    ldrh	r1, [r2, #6]
    sub	r0, r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r5, =PromptState
    ldr	r2, =PromptState_box_height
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
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #184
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
    bl	DrawQuestionBoxColumn
    movs	r0, #56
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
    movs	r6, #7
    str	r6, [sp, #0]
    movs	r2, #4
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #152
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
    bl	DrawQuestionBoxColumn
    movs	r0, #88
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
    bl	DrawQuestionBoxColumn
    mov	r1, r8
    ldrh	r0, [r1, #6]
    add	r0, #120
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
    bl	DrawQuestionBoxColumn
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
    bl	DrawQuestionBoxColumn
.L_skip_2:
    ldr	r3, =DuelFieldState
    ldr	r4, [r3, #0]
    lsl	r1, r4, #15
    lsr	r0, r1, #24
    cmp	r0, #1
    bls	.L_skip_10
    ldrh	r0, [r3, #6]
    cmp	r0, #15
    bls	.L_skip_11
    strh	r7, [r3, #6]
    lsr	r0, r1, #24
    add	r0, #1
    movs	r1, #255
    and	r1, r0
    lsl	r1, r1, #9
    ldr	r5, =0xFFFE01FF
    add	r2, r5, #0
    and	r2, r4
    orr	r2, r1
    str	r2, [r3, #0]
    movs	r1, #255
    and	r0, r1
    cmp	r0, #8
    bls	.L_skip_10
    movs	r0, #0
    strh	r0, [r3, #6]
    and	r2, r5
    str	r2, [r3, #0]
    ldr	r0, =~DuelFieldState_show_step_MASK
    ldrh	r2, [r3, #2]
    and	r0, r2
    strh	r0, [r3, #2]
    movs	r0, #1
    b	.L_skip_12
    .ltorg
.L_skip_11:
    add	r0, r0, r7
    strh	r0, [r3, #6]
.L_skip_10:
    movs	r0, #0
.L_skip_12:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
