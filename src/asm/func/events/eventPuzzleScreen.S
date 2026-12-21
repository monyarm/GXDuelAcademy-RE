.file "eventPuzzleScreen.S"
.thumb
@ Event opcode 45: duel-puzzle screen (F_080E967C).
EventPuzzleScreen:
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
    bne	.L_skip_18
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_4:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_4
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
.L_skip_18:
    ldr	r0, =RoomState
    ldrh	r0, [r0, #16]
    cmp	r0, #5
    bhi	.L_skip_19
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_4
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_4:
    .word .L_case_22
    .word .L_case_23
    .word .L_case_24
    .word .L_case_25
    .word .L_case_26
    .word .L_case_27
.L_case_22:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_19
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_23:
    bl	F_080E967C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    b	.L_skip_20
.L_case_24:
    bl	F_080EA480
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_19
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_20
.L_case_25:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_19
    bl	FadeScreenToBlack
    b	.L_skip_20
.L_case_26:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_19
    movs	r6, #0
.L_skip_20:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_19
    .ltorg
.L_case_27:
    movs	r6, #1
.L_skip_19:
    add	r0, r6, #0
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
