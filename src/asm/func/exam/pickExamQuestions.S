.file "pickExamQuestions.S"
.thumb
PickExamQuestions:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #12
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	r8, r0
    movs	r7, #10
    movs	r1, #0
    mov	sl, r1
    movs	r2, #0
    str	r2, [sp, #0]
    movs	r4, #0
    movs	r5, #1
    lsl	r3, r7, #4
    str	r3, [sp, #4]
    lsl	r0, r7, #24
    str	r0, [sp, #8]
    ldr	r0, =SaveData
    ldr	r3, =SaveData_exam_questions + 0x4
    add	r2, r0, r3
.L_loop:
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #31
    cmp	r0, #0
    bne	.L_skip
    add	r1, #1
.L_skip:
    add	r2, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop
    cmp	r1, r7
    bcc	.L_skip_2
    lsl	r0, r7, #15
    bl	Div
    mov	r9, r0
    movs	r5, #1
    movs	r6, #0
    cmp	r4, r7
    bcc	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    bl	Random
    add	r2, r0, #0
    ldr	r0, =0x00007FFF
    and	r2, r0
    ldr	r1, =SaveData
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, =SaveData_exam_questions
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_5
    lsl	r0, r1, #31
    cmp	r0, #0
    bne	.L_skip_5
    cmp	r2, r9
    bhi	.L_skip_5
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r5, [r1, #0]
    movs	r0, #4
    ldrb	r2, [r3, #0]
    orr	r0, r2
    strb	r0, [r3, #0]
    add	r4, #1
.L_skip_5:
    add	r5, #1
    cmp	r5, #200
    bls	.L_skip_6
    movs	r5, #1
.L_skip_6:
    add	r6, #1
    cmp	r4, r7
    bcc	.L_skip_7
    b	.L_skip_4
.L_skip_7:
    ldr	r0, =0x000007CF
    cmp	r6, r0
    bls	.L_skip_3
.L_skip_2:
    cmp	r4, r7
    bcc	.L_skip_8
    b	.L_skip_4
.L_skip_8:
    movs	r5, #1
    ldr	r0, =SaveData
    add	r3, r0, #4
.L_loop_2:
    ldr	r0, =SaveData_exam_questions
    add	r2, r3, r0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_9
    lsl	r0, r1, #31
    cmp	r0, #0
    bne	.L_skip_9
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r5, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #1
    cmp	r4, r7
    bne	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    add	r3, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_2
    cmp	r4, r7
    bcc	.L_skip_10
    b	.L_skip_4
.L_skip_10:
    sub	r3, r7, r4
    movs	r5, #1
    ldr	r0, =SaveData
    add	r2, r0, #4
    ldr	r6, =SaveData_exam_questions
.L_loop_3:
    add	r0, r2, r6
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_11
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_11
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_11
    movs	r0, #1
    add	sl, r0
.L_skip_11:
    add	r2, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_3
    cmp	sl, r3
    bcc	.L_skip_12
    lsl	r0, r3, #15
    mov	r1, sl
    bl	Div
    mov	r9, r0
    movs	r5, #1
    movs	r6, #0
    cmp	r4, r7
    bcc	.L_skip_13
    b	.L_skip_4
.L_skip_13:
    bl	Random
    add	r2, r0, #0
    ldr	r0, =0x00007FFF
    and	r2, r0
    ldr	r1, =SaveData
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r1, =SaveData_exam_questions
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_14
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_14
    cmp	r2, r9
    bhi	.L_skip_14
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r5, [r1, #0]
    movs	r0, #4
    ldrb	r2, [r3, #0]
    orr	r0, r2
    strb	r0, [r3, #0]
    add	r4, #1
.L_skip_14:
    add	r5, #1
    cmp	r5, #200
    bls	.L_skip_15
    movs	r5, #1
.L_skip_15:
    add	r6, #1
    cmp	r4, r7
    bcc	.L_skip_16
    b	.L_skip_4
.L_skip_16:
    ldr	r0, =0x000007CF
    cmp	r6, r0
    bls	.L_skip_13
.L_skip_12:
    cmp	r4, r7
    bcc	.L_skip_17
    b	.L_skip_4
.L_skip_17:
    movs	r5, #1
    ldr	r0, =SaveData
    add	r3, r0, #4
.L_loop_4:
    ldr	r0, =SaveData_exam_questions
    add	r2, r3, r0
    ldrb	r1, [r2, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_18
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_18
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r5, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #1
    cmp	r4, r7
    beq	.L_skip_4
.L_skip_18:
    add	r3, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_4
    cmp	r4, r7
    bcs	.L_skip_4
    sub	r2, r7, r4
    mov	ip, r2
    movs	r6, #1
    movs	r3, #0
    mov	r9, r3
    movs	r5, #1
    ldr	r0, =SaveData
    add	r2, r0, #4
    ldr	r3, =SaveData_exam_questions
.L_loop_5:
    add	r0, r2, r3
    ldrb	r1, [r0, #0]
    lsl	r0, r1, #31
    cmp	r0, #0
    beq	.L_skip_19
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_19
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_19
    ldr	r0, [sp, #0]
    add	r0, #1
    str	r0, [sp, #0]
.L_skip_19:
    add	r2, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_5
    ldr	r1, [sp, #0]
    cmp	r1, #0
    beq	.L_skip_20
    mov	r2, ip
    lsl	r0, r2, #15
    bl	Div
    add	r5, r0, #0
    b	.L_skip_21
    .ltorg
.L_skip_20:
    movs	r5, #128
    lsl	r5, r5, #8
    b	.L_skip_21
.L_loop_6:
    bl	Random
    add	r2, r0, #0
    ldr	r0, =0x00007FFF
    and	r2, r0
    ldr	r1, =SaveData
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r1, =SaveData_exam_questions
    add	r3, r0, r1
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #29
    cmp	r0, #0
    blt	.L_skip_22
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip_22
    cmp	r2, r5
    bhi	.L_skip_22
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r6, [r1, #0]
    movs	r0, #4
    ldrb	r2, [r3, #0]
    orr	r0, r2
    strb	r0, [r3, #0]
    add	r4, #1
.L_skip_22:
    add	r6, #1
    cmp	r6, #200
    bls	.L_skip_23
    movs	r6, #1
.L_skip_23:
    movs	r3, #1
    add	r9, r3
.L_skip_21:
    cmp	r4, r7
    bcs	.L_skip_4
    ldr	r0, =0x00000F9F
    cmp	r9, r0
    bls	.L_loop_6
    cmp	r4, r7
    bcs	.L_skip_4
    movs	r5, #1
    ldr	r0, =SaveData
    ldr	r1, =SaveData_exam_questions + 0x4
    add	r2, r0, r1
.L_loop_7:
    ldrb	r3, [r2, #0]
    lsl	r0, r3, #29
    cmp	r0, #0
    blt	.L_skip_24
    lsl	r0, r4, #1
    mov	r1, r8
    add	r1, #36
    add	r1, r1, r0
    strh	r5, [r1, #0]
    movs	r0, #4
    ldrb	r1, [r2, #0]
    orr	r0, r1
    strb	r0, [r2, #0]
    add	r4, #1
    cmp	r4, r7
    beq	.L_skip_4
.L_skip_24:
    add	r2, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_7
.L_skip_4:
    movs	r5, #1
    ldr	r0, =SaveData
    movs	r2, #5
    neg	r2, r2
    ldr	r3, =SaveData_exam_questions + 0x4
    add	r1, r0, r3
.L_loop_8:
    add	r0, r2, #0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    add	r1, #4
    add	r5, #1
    cmp	r5, #200
    bls	.L_loop_8
    movs	r5, #0
    ldr	r1, [sp, #4]
    sub	r0, r1, r7
    lsl	r0, r0, #1
    cmp	r5, r0
    bcs	.L_skip_25
    mov	r6, r8
    add	r6, #36
    mov	r9, r0
.L_loop_9:
    bl	Random
    add	r1, r7, #0
    bl	Mod
    add	r4, r0, #0
    bl	Random
    add	r1, r7, #0
    bl	Mod
    lsl	r4, r4, #1
    add	r4, r6, r4
    ldrh	r2, [r4, #0]
    lsl	r0, r0, #1
    add	r0, r6, r0
    ldrh	r1, [r0, #0]
    strh	r1, [r4, #0]
    strh	r2, [r0, #0]
    add	r5, #1
    cmp	r5, r9
    bcc	.L_loop_9
.L_skip_25:
    ldr	r2, [sp, #8]
    lsr	r0, r2, #16
    movs	r1, #0
    mov	r3, r8
    strh	r0, [r3, #12]
    movs	r0, #150
    lsl	r0, r0, #3
    strh	r0, [r3, #20]
    movs	r0, #60
    strh	r0, [r3, #14]
    strh	r1, [r3, #22]
    str	r1, [r3, #24]
    bl	ShowExamPoints
    movs	r0, #7
    bl	PlayMusic
    movs	r0, #1
    add	sp, #12
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
