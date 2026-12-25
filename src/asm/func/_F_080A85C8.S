.file "_F_080A85C8.S"
.thumb
F_080A85C8:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    sub	sp, #4
    ldr	r2, =ScreenWork
    ldrh	r0, [r2, #0]
    lsl	r4, r0, #21
    lsr	r1, r4, #28
    ldr	r0, =0x0000FFF7
    asr	r0, r1
    movs	r1, #1
    and	r0, r1
    add	r7, r2, #0
    cmp	r0, #0
    bne	.L_skip
    ldrb	r5, [r7, #2]
    lsl	r3, r5, #24
    lsr	r0, r3, #28
    cmp	r0, #7
    bls	.L_skip_2
    b	.L_case_4
.L_skip_2:
    ldrh	r1, [r7, #20]
    lsl	r0, r1, #22
    lsr	r0, r0, #28
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #2
    ldrb	r1, [r7, #20]
    lsl	r0, r1, #26
    lsr	r0, r0, #26
    ldr	r1, =keyboard_jp_2
    add	r0, r0, r1
    add	r4, r2, r0
    lsr	r1, r3, #28
    add	r1, #1
    lsl	r1, r1, #4
    movs	r0, #15
    and	r0, r5
    orr	r0, r1
    strb	r0, [r7, #2]
    lsr	r0, r3, #28
    add	r1, r7, #4
    add	r0, r0, r1
    ldrh	r1, [r4, #0]
    strb	r1, [r0, #0]
    b	.L_skip_3
    .ltorg
.L_skip:
    lsr	r0, r4, #28
    cmp	r0, #5
    bls	.L_skip_4
    ldrb	r2, [r7, #2]
    lsr	r5, r2, #4
    sub	r0, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldrh	r3, [r7, #20]
    lsl	r1, r3, #22
    lsr	r1, r1, #28
    lsl	r1, r1, #1
    ldrb	r3, [r7, #20]
    lsl	r2, r3, #26
    lsr	r2, r2, #26
    add	r1, r1, r2
    bl	GetMiscStrings
    add	r4, r0, #0
    b	.L_skip_5
.L_loop_2:
    add	r1, r5, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r2, r5, #0
    add	r3, r7, #4
    add	r1, r1, r3
    strb	r6, [r1, #0]
    add	r4, #1
    add	r0, r2, #1
    lsl	r0, r0, #16
    lsr	r5, r0, #16
    add	r2, r2, r3
    ldrb	r0, [r4, #0]
    strb	r0, [r2, #0]
    b	.L_skip_6
.L_loop:
    add	r0, r5, #0
    add	r1, r0, #1
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    add	r1, r7, #4
    add	r0, r0, r1
    strb	r2, [r0, #0]
.L_skip_6:
    add	r4, #1
.L_skip_5:
    cmp	r5, #7
    bhi	.L_skip_7
    ldrb	r6, [r4, #0]
    lsl	r0, r6, #24
    add	r2, r6, #0
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r0, #0
    bge	.L_loop
    cmp	r5, #6
    bls	.L_loop_2
.L_skip_7:
    ldr	r3, =ScreenWork
    ldrb	r2, [r3, #2]
    lsr	r0, r2, #4
    cmp	r0, r5
    bne	.L_skip_8
    b	.L_case_4
.L_skip_8:
    lsl	r1, r5, #4
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r5, #0
    mov	r8, r5
    lsr	r0, r4, #28
    cmp	r0, #5
    bls	.L_skip_10
    b	.L_case_4
.L_skip_10:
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
.L_case:
    ldr	r4, =keyboard_jp_0
    b	.L_skip_11
    .ltorg
.L_case_2:
    ldr	r4, =keyboard_jp_1
    b	.L_skip_11
    .ltorg
.L_case_3:
    ldr	r4, =keyboard_jp_3
    b	.L_skip_11
    .ltorg
.L_case_5:
    ldr	r4, =keyboard_jp_4
    b	.L_skip_11
    .ltorg
.L_case_6:
    ldr	r4, =keyboard_jp_5
.L_skip_11:
    ldrh	r0, [r7, #20]
    lsl	r1, r0, #22
    lsr	r1, r1, #28
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    ldrb	r2, [r7, #20]
    lsl	r1, r2, #26
    lsr	r1, r1, #26
    add	r0, r0, r1
    lsl	r0, r0, #1
    add	r4, r4, r0
    ldrb	r3, [r7, #2]
    lsl	r1, r3, #24
    lsr	r0, r1, #28
    cmp	r0, #1
    bls	.L_skip_12
    ldrh	r5, [r4, #0]
    ldr	r2, =0x00007EB6
    add	r0, r5, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bhi	.L_skip_12
    lsr	r0, r1, #28
    sub	r0, #2
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    add	r2, r0, #1
    add	r1, r7, #4
    add	r6, r2, r1
    add	r5, r0, r1
    ldrb	r3, [r5, #0]
    lsl	r0, r3, #8
    ldrb	r1, [r6, #0]
    orr	r0, r1
    mov	r1, sp
    strh	r0, [r1, #0]
    ldrh	r1, [r4, #0]
    ldr	r0, =0x0000814A
    cmp	r1, r0
    bne	.L_skip_13
    mov	r0, sp
    bl	AddDakuten
    cmp	r0, #0
    beq	.L_skip_12
    mov	r0, sp
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    strb	r0, [r5, #0]
    mov	r0, sp
    ldrh	r0, [r0, #0]
    strb	r0, [r6, #0]
    b	.L_skip_3
    .ltorg
.L_skip_13:
    ldr	r0, =0x0000814B
    cmp	r1, r0
    bne	.L_skip_12
    mov	r0, sp
    bl	AddHandakuten
    cmp	r0, #0
    beq	.L_skip_12
    mov	r0, sp
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    strb	r0, [r5, #0]
    mov	r0, sp
    ldrh	r0, [r0, #0]
    strb	r0, [r6, #0]
    movs	r2, #1
    mov	r8, r2
.L_skip_12:
    mov	r3, r8
    cmp	r3, #0
    bne	.L_skip_3
    ldr	r3, =ScreenWork
    ldrb	r5, [r3, #2]
    lsl	r1, r5, #24
    lsr	r0, r1, #28
    cmp	r0, #6
    bls	.L_skip_14
.L_case_4:
    movs	r0, #3
    bl	PlaySfx
    movs	r0, #0
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_14:
    lsr	r0, r1, #28
    add	r2, r3, #4
    add	r0, r0, r2
    ldrh	r5, [r4, #0]
    lsr	r1, r5, #8
    strb	r1, [r0, #0]
    ldrb	r1, [r3, #2]
    lsr	r0, r1, #4
    add	r0, #1
    add	r0, r0, r2
    ldrh	r1, [r4, #0]
    strb	r1, [r0, #0]
    ldrb	r2, [r3, #2]
    lsr	r1, r2, #4
    add	r1, #2
    lsl	r1, r1, #4
.L_skip_9:
    movs	r0, #15
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #2]
.L_skip_3:
    bl	UpdateNameEntryLetterPlace
    bl	DrawEnteredName
    movs	r0, #1
    bl	PlaySfx
    movs	r0, #1
.L_skip_15:
    add	sp, #4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
