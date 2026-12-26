.file "eventDeckPoolScreen.S"
.thumb
@ Event opcode 39: deck-pool selection screen (GetTimedDuelTier).
EventDeckPoolScreen:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #116
    movs	r0, #0
    mov	sl, r0
    ldr	r2, =RoomState
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #128
    ldrb	r1, [r1, #0]
    and	r0, r1
    add	r5, r2, #0
    ldr	r6, =NextScreen
    cmp	r0, #0
    bne	.L_skip
    mov	r1, sl
    strh	r1, [r6, #0]
    strh	r1, [r6, #2]
    movs	r4, #0
    movs	r1, #0
    add	r0, r6, #4
.L_loop:
    strh	r1, [r0, #0]
    add	r0, #2
    add	r4, #1
    cmp	r4, #7
    bls	.L_loop
    movs	r2, #170
    lsl	r2, r2, #1
    add	r1, r5, r2
    movs	r0, #128
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
.L_skip:
    ldrh	r0, [r6, #0]
    cmp	r0, #5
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
.L_case:
    bl	ClearScreenFade
    b	.L_skip_4
.L_case_2:
    bl	GetHighestOpenTimedDuelTier
    mov	r9, r0
    mov	r7, r9
    add	r0, sp, #16
    mov	r8, r0
.L_loop_4:
    movs	r5, #0
    movs	r4, #0
    ldr	r0, =SaveData
    ldr	r1, =SaveData_timed_duels
    add	r6, r0, r1
.L_loop_2:
    add	r0, r4, #0
    bl	GetTimedDuelTier
    cmp	r0, r7
    bne	.L_skip_5
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #29
    cmp	r0, #0
    blt	.L_skip_5
    mov	r1, r8
    add	r0, r1, r5
    strb	r4, [r0, #0]
    add	r5, #1
.L_skip_5:
    add	r6, #4
    add	r4, #1
    cmp	r4, #99
    bls	.L_loop_2
    cmp	r5, #0
    bne	.L_skip_6
    movs	r4, #0
    ldr	r0, =SaveData
    ldr	r2, =SaveData_timed_duels
    add	r6, r0, r2
.L_loop_3:
    add	r0, r4, #0
    bl	GetTimedDuelTier
    cmp	r0, r7
    bne	.L_skip_7
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    blt	.L_skip_7
    mov	r2, r8
    add	r0, r2, r5
    strb	r4, [r0, #0]
    add	r5, #1
.L_skip_7:
    add	r6, #4
    add	r4, #1
    cmp	r4, #99
    bls	.L_loop_3
    cmp	r5, #0
    bne	.L_skip_6
    sub	r7, #1
    cmp	r7, #0
    bne	.L_loop_4
    movs	r4, #0
.L_loop_5:
    add	r0, r4, #0
    bl	GetTimedDuelTier
    cmp	r0, r9
    bhi	.L_skip_8
    mov	r1, r8
    add	r0, r1, r5
    strb	r4, [r0, #0]
    add	r5, #1
.L_skip_8:
    add	r4, #1
    cmp	r4, #99
    bls	.L_loop_5
.L_skip_6:
    bl	Random
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    add	r1, r5, #0
    bl	Mod
    ldr	r1, =NextScreen
    add	r0, r8
    ldrb	r0, [r0, #0]
    movs	r2, #0
    strh	r0, [r1, #4]
    strh	r2, [r1, #6]
    strh	r2, [r1, #8]
    b	.L_skip_9
    .ltorg
.L_case_3:
    movs	r2, #8
    ldrsh	r0, [r6, r2]
    cmp	r0, #0
    bne	.L_skip_10
    movs	r1, #4
    ldrsh	r0, [r6, r1]
    add	r5, r0, #1
    bl	GetTimedDuelTimeLimit
    add	r4, r0, #0
    movs	r2, #4
    ldrsh	r0, [r6, r2]
    bl	GetTimedDuelTier
    add	r2, r0, #0
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0809D650
    movs	r0, #1
    strh	r0, [r6, #8]
.L_skip_10:
    bl	F_0809D908
    cmp	r0, #1
    bne	.L_skip_11
    bl	ResetRoomWindows
    movs	r0, #0
    strh	r0, [r6, #8]
    b	.L_skip_12
.L_case_4:
    ldr	r4, [r5, #12]
    mov	r1, sp
    ldrh	r0, [r6, #4]
    movs	r2, #0
    strh	r0, [r1, #0]
    mov	r0, sp
    strh	r2, [r0, #2]
    strh	r2, [r0, #4]
    movs	r0, #36
    bl	RunSubCommand
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_13
    ldrh	r0, [r6, #0]
    add	r0, #1
    strh	r0, [r6, #0]
.L_skip_13:
    str	r4, [r5, #12]
    movs	r0, #170
    lsl	r0, r0, #1
    add	r1, r5, r0
    movs	r0, #5
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_11
.L_case_5:
    ldrh	r0, [r6, #6]
    add	r0, #1
    strh	r0, [r6, #6]
    lsl	r0, r0, #16
    cmp	r0, #0
    bgt	.L_skip_12
    movs	r0, #0
    strh	r0, [r6, #8]
    movs	r0, #2
    strh	r0, [r6, #0]
    b	.L_skip_11
.L_skip_12:
    ldrh	r0, [r6, #0]
    add	r0, #1
    strh	r0, [r6, #0]
    b	.L_skip_11
.L_case_6:
    bl	UpdateHeadChecksum
.L_skip_4:
    ldr	r1, =NextScreen
.L_skip_9:
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    b	.L_skip_11
    .ltorg
.L_skip_3:
    movs	r0, #1
    mov	sl, r0
.L_skip_11:
    mov	r0, sl
    add	sp, #116
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
