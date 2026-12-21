.file "eventTimedDuelMatch.S"
.thumb
@ Event opcode 36: plays a timed-duel screen and updates its SaveData+0x5E44 record.
EventTimedDuelMatch:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r1, r0, #0
    movs	r0, #0
    mov	r8, r0
    ldrh	r6, [r1, #0]
    ldr	r0, =SysState
    ldr	r2, =UnkRam_03000249 - SysState
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #4
    beq	.L_skip
    cmp	r0, #5
    beq	.L_skip_2
    movs	r4, #0
    b	.L_skip_3
    .ltorg
.L_skip:
    ldrh	r4, [r1, #2]
    b	.L_skip_3
.L_skip_2:
    ldrh	r4, [r1, #4]
.L_skip_3:
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    cmp	r0, #0
    bne	.L_skip_4
    movs	r2, #0
    movs	r1, #7
    add	r0, r5, #0
    add	r0, #34
.L_loop:
    strh	r2, [r0, #0]
    sub	r0, #2
    sub	r1, #1
    cmp	r1, #0
    bge	.L_loop
    movs	r7, #0
    strh	r7, [r5, #18]
    movs	r0, #3
    add	r1, r6, #0
    bl	F_08006DD8
    cmp	r0, #0
    bne	.L_skip_5
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_5:
    ldr	r1, =SysState
    movs	r2, #130
    lsl	r2, r2, #2
    add	r1, r1, r2
    ldr	r0, =0xFFFFFC0F
    ldrh	r2, [r1, #0]
    and	r0, r2
    strh	r0, [r1, #0]
    ldr	r0, =SaveData
    lsl	r1, r6, #2
    add	r1, r1, r0
    ldr	r0, =0x00005E44
    add	r1, r1, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    bl	ClearScreenFade
    strh	r7, [r5, #16]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #2
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_4:
    ldr	r0, =RoomState
    ldrh	r3, [r0, #16]
    add	r5, r0, #0
    cmp	r3, #4
    bls	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    lsl	r0, r3, #2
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
.L_case:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E25BC
    cmp	r0, #1
    bne	.L_skip_7
    movs	r0, #0
    bl	RoomCleanupForMenu
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r4, =SysState
    movs	r0, #129
    lsl	r0, r0, #2
    add	r1, r4, r0
    ldr	r0, [r1, #0]
    cmp	r0, #0
    beq	.L_skip_9
    movs	r0, #0
    strh	r0, [r5, #18]
    ldr	r0, [r1, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r1, =UnkRam_03000249 - SysState
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    ldr	r3, =SaveData
    lsl	r2, r6, #2
    cmp	r0, #4
    bne	.L_skip_10
    add	r1, r2, r3
    ldr	r4, =0x00005E44
    add	r1, r1, r4
    movs	r0, #2
    ldrb	r4, [r1, #0]
    orr	r0, r4
    strb	r0, [r1, #0]
.L_skip_10:
    add	r2, r2, r3
    ldr	r0, =0x00005E44
    add	r2, r2, r0
    movs	r0, #4
    ldrb	r1, [r2, #0]
    orr	r0, r1
    movs	r1, #1
    orr	r0, r1
    strb	r0, [r2, #0]
.L_skip_9:
    ldrh	r0, [r5, #16]
    add	r0, #1
    strh	r0, [r5, #16]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    add	r0, r4, #0
    movs	r1, #1
    bl	RoomMenuTransitionUpdate
    cmp	r0, #1
    bne	.L_skip_7
    bl	FadeScreenToBlack
    b	.L_skip_8
.L_case_4:
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E2634
    cmp	r0, #1
    bne	.L_skip_7
    movs	r2, #0
    mov	r8, r2
.L_skip_8:
    ldr	r1, =RoomState
    ldrh	r0, [r1, #16]
    add	r0, #1
    strh	r0, [r1, #16]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    cmp	r4, #0
    beq	.L_skip_11
    add	r0, r4, #0
    bl	GetEventScript
    ldr	r1, =RoomState
    str	r0, [r1, #12]
    movs	r4, #170
    lsl	r4, r4, #1
    add	r1, r1, r4
    movs	r0, #4
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip_11:
    bl	UpdateHeadChecksum
    movs	r4, #1
    mov	r8, r4
.L_skip_7:
    mov	r0, r8
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
