.file "eventNameEntry.S"
.thumb
@ Event opcode 57: name-entry screen with a confirmation script.
EventNameEntry:
    push	{r4, r5, r6, r7, lr}
    movs	r7, #0
    ldrh	r6, [r0, #0]
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r4, r2, #0
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #0
    movs	r2, #0
    add	r1, r4, #0
    add	r1, #20
.L_loop:
    strh	r2, [r1, #0]
    add	r1, #2
    add	r0, #1
    cmp	r0, #7
    bls	.L_loop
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
.L_skip:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r4, r1, #0
    cmp	r0, #8
    bls	.L_skip_2
    b	.L_skip_3
.L_skip_2:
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
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeOut
    cmp	r0, #1
    beq	.L_skip_4
    b	.L_skip_3
.L_skip_4:
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_5
    .ltorg
.L_case_2:
    bl	F_080A88AC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    beq	.L_skip_6
    b	.L_skip_3
.L_skip_6:
    bl	F_080A8810
    ldr	r0, =SaveData + SaveData_player_name
    bl	F_080A8820
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    bl	F_080A88FC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_3
    b	.L_skip_5
.L_case_4:
    bl	F_080A9458
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_3
    b	.L_skip_5
.L_case_5:
    bl	F_080A947C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_3
    b	.L_skip_5
.L_case_6:
    bl	F_080A94DC
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_3
    ldr	r0, =SaveData + SaveData_player_name
    bl	F_080A94A0
    cmp	r0, #1
    bne	.L_skip_7
    ldr	r0, =RoomState
    ldr	r2, =RoomState_unk_155_0
    add	r1, r0, r2
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    ldr	r0, =RoomState
    ldr	r2, =RoomState_unk_155_0
    add	r1, r0, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
.L_skip_8:
    strb	r0, [r1, #0]
    bl	F_0809BF5C
    bl	F_0809BF84
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_7:
    ldr	r0, =0x00000155
    add	r1, r4, r0
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #0
    cmp	r0, #0
    bne	.L_skip_9
    add	r1, r6, #0
.L_skip_9:
    add	r0, r1, #0
    movs	r1, #0
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_3
    bl	FadeScreenToBlack
    ldrh	r0, [r4, #16]
    add	r0, #1
    strh	r0, [r4, #16]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_8:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	FadeIn
    cmp	r0, #1
    bne	.L_skip_3
    movs	r7, #0
.L_skip_5:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_9:
    ldr	r2, =0x00000155
    add	r1, r4, r2
    movs	r0, #64
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_10
    add	r0, r6, #0
    bl	GetEventScript
    str	r0, [r4, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r4, r0
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_10:
    movs	r7, #1
.L_skip_3:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
