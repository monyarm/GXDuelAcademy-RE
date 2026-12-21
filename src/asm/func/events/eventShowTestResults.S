.file "eventShowTestResults.S"
.thumb
@ Event opcode 38: test-results screen (F_080CA71C).
EventShowTestResults:
    push	{r4, r5, r6, lr}
    movs	r6, #0
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_12
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_2:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_2
    ldr	r4, =RoomState
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	ClearScreenFade
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r1, [r4, #0]
    orr	r0, r1
    strb	r0, [r4, #0]
.L_skip_12:
    ldr	r0, =RoomState
    ldrh	r0, [r0, #16]
    cmp	r0, #8
    bhi	.L_skip_13
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_2:
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_12
    .word .L_case_13
    .word .L_case_14
.L_case_6:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_13
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    bl	F_080CA71C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_8:
    bl	F_080CAABC
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_9:
    bl	F_080CAAF0
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_10:
    bl	F_080CADFC
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_11:
    bl	F_080CAE18
    cmp	r0, #1
    bne	.L_skip_13
    b	.L_skip_14
.L_case_12:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_13
    bl	FadeScreenToBlack
    b	.L_skip_14
.L_case_13:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_13
    movs	r6, #0
.L_skip_14:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_14:
    movs	r6, #1
.L_skip_13:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
