.file "eventIntro.S"
.thumb
@ Event opcode 55: plays the intro/logo screen sequence, then continues with the script.
EventIntro:
    push	{r4, r5, r6, r7, lr}
    movs	r6, #0
    ldrh	r2, [r0, #0]
    neg	r1, r2
    orr	r1, r2
    lsr	r7, r1, #31
    ldr	r3, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r3, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_24
    movs	r0, #0
    movs	r2, #0
    add	r1, r3, #0
    add	r1, #20
.L_loop_5:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop_5
    ldr	r4, =RoomState
    movs	r5, #0
    strh	r5, [r4, #18]
    bl	ClearScreenFade
    strh	r5, [r4, #16]
    movs	r1, #170
    lsl	r1, r1, #1
    add	r4, r4, r1
    movs	r0, #2
    ldrb	r2, [r4, #0]
    orr	r0, r2
    strb	r0, [r4, #0]
.L_skip_24:
    ldr	r0, =RoomState
    ldrh	r0, [r0, #16]
    cmp	r0, #5
    bhi	.L_skip_25
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable_6
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable_6:
    .word .L_case_35
    .word .L_case_36
    .word .L_case_37
    .word .L_case_38
    .word .L_case_39
    .word .L_case_40
.L_case_35:
    movs	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_25
    movs	r0, #1
    bl	RoomCleanupForMenu
    b	.L_skip_26
.L_case_36:
    bl	F_080DB820
    b	.L_skip_26
.L_case_37:
    bl	F_080DBB84
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_25
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_26
.L_case_38:
    movs	r0, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_25
    cmp	r7, #1
    bne	.L_case_40
    bl	FadeScreenToBlack
    b	.L_skip_26
.L_case_39:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_25
    movs	r6, #0
.L_skip_26:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_25
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_40:
    movs	r6, #1
.L_skip_25:
    add	r0, r6, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
