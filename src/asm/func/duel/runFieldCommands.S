.file "runFieldCommands.S"
.thumb
RunFieldCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	sl, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r6, =DuelState
    movs	r0, #30
    ldrb	r1, [r6, #24]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    bl	RunCommandMenu
    cmp	r0, #2
    beq	.L_skip_3
    b	.L_case_2
.L_skip_3:
    ldrh	r2, [r6, #24]
    lsl	r0, r2, #23
    lsr	r1, r0, #28
    cmp	r1, #1
    beq	.L_skip_4
    cmp	r1, #13
    beq	.L_skip_5
    movs	r0, #2
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldrb	r2, [r6, #27]
    lsr	r0, r2, #2
    ldrb	r6, [r6, #28]
    and	r1, r6
    lsl	r1, r1, #6
    orr	r1, r0
    cmp	r1, #15
    bls	.L_skip_6
    b	.L_case_2
.L_skip_6:
    lsl	r0, r1, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case
    .word .L_case_3
    .word .L_case_4
    .word .L_case_2
    .word .L_case_2
    .word .L_case
.L_case:
    ldr	r0, =DuelState
    ldr	r2, [r0, #28]
    movs	r1, #255
    lsl	r1, r1, #9
    add	r0, r2, #0
    and	r0, r1
    cmp	r0, r1
    bne	.L_skip_7
    b	.L_case_2
.L_skip_7:
    lsl	r0, r2, #15
    lsr	r0, r0, #24
    bl	ShowCardDetailsAt
    b	.L_case_2
    .ltorg
.L_case_3:
    ldr	r4, =DuelState
    ldrb	r0, [r4, #27]
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    movs	r0, #1
    bl	StartEffectCardList
    ldrb	r4, [r4, #27]
    lsl	r1, r4, #30
    lsr	r1, r1, #31
    movs	r0, #1
    bl	ShowCardPile
    b	.L_case_2
    .ltorg
.L_case_4:
    ldr	r4, =DuelState
    ldrb	r2, [r4, #27]
    lsl	r1, r2, #30
    lsr	r1, r1, #31
    movs	r0, #2
    bl	StartEffectCardList
    ldrb	r4, [r4, #27]
    lsl	r1, r4, #30
    lsr	r1, r1, #31
    movs	r0, #2
    bl	ShowCardPile
    b	.L_case_2
    .ltorg
.L_skip_5:
    ldr	r0, [r6, #28]
    lsl	r0, r0, #15
    lsr	r0, r0, #24
    bl	ShowActivationSettingsAt
    b	.L_case_2
.L_skip_2:
    bl	PickFieldPlace
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_8
    b	.L_skip_9
.L_skip_8:
    cmp	r7, #0
    bne	.L_skip_10
    b	.L_case_2
.L_skip_10:
    ldr	r3, =Duelist
    ldr	r1, =0x00005666
    add	r0, r3, r1
    ldrh	r2, [r0, #0]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #31
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    mov	r9, r0
    lsr	r4, r0, #24
    lsr	r2, r2, #8
    mov	r8, r2
    movs	r0, #127
    and	r2, r0
    mov	r8, r2
    cmp	r4, #13
    beq	.L_skip_11
    cmp	r4, #13
    bgt	.L_skip_12
    cmp	r4, #11
    blt	.L_skip_13
    add	r0, r7, #0
    add	r1, r5, #0
    add	r2, r4, #0
    bl	GetPileCommands
    lsl	r0, r0, #16
    lsr	r0, r0, #7
    ldr	r1, [r6, #24]
    ldr	r2, =0xFE0001FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r6, #24]
    ldr	r0, =0x01FFFE00
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_14
    ldr	r0, [r6, #28]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    str	r0, [r6, #28]
    lsl	r1, r5, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r2, [r6, #27]
    and	r0, r2
    orr	r0, r1
    movs	r1, #63
    and	r1, r4
    lsl	r1, r1, #2
    movs	r2, #3
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #27]
    mov	r0, r9
    lsr	r1, r0, #30
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r6, #28]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r6, #28]
    mov	r0, r8
    lsl	r1, r0, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r6, #28]
    and	r0, r2
    orr	r0, r1
    strh	r0, [r6, #28]
    bl	StartCommandMenu
    b	.L_case_2
    .ltorg
.L_skip_12:
    cmp	r4, #14
    beq	.L_skip_15
    b	.L_skip_13
.L_skip_11:
    movs	r0, #3
    add	r1, r5, #0
    bl	StartEffectCardList
    movs	r0, #3
.L_loop:
    add	r1, r5, #0
    bl	ShowCardPile
    b	.L_case_2
.L_skip_15:
    movs	r0, #4
    add	r1, r5, #0
    bl	StartEffectCardList
    movs	r0, #4
    b	.L_loop
.L_skip_14:
    movs	r0, #3
    bl	PlaySfx
    b	.L_case_2
.L_skip_13:
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r1, r0, r2
    ldrb	r0, [r1, #0]
    cmp	r0, #255
    beq	.L_skip_16
    add	r6, r0, #0
    add	r1, r7, #0
    mov	r2, sl
    bl	GetFieldCardCommands
    ldr	r7, =DuelState
    lsl	r0, r0, #16
    lsr	r0, r0, #7
    ldr	r1, [r7, #24]
    ldr	r2, =~(DuelState_commands_MASK << 8)
    and	r1, r2
    orr	r1, r0
    str	r1, [r7, #24]
    ldr	r0, =DuelState_commands_MASK << 8
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_16
    lsl	r2, r6, #9
    ldr	r0, [r7, #28]
    ldr	r1, =~DuelState_command_location_MASK
    and	r0, r1
    orr	r0, r2
    str	r0, [r7, #28]
    movs	r5, #127
    add	r0, r6, #0
    and	r0, r5
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    lsr	r1, r6, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r1
    add	r4, r4, r0
    ldr	r0, =Duelist
    add	r4, r4, r0
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #31
    lsl	r0, r0, #1
    movs	r1, #3
    neg	r1, r1
    ldrb	r2, [r7, #27]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #27]
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r3, r5, #0
    and	r3, r0
    movs	r0, #63
    and	r0, r3
    lsl	r0, r0, #2
    movs	r2, #3
    and	r1, r2
    orr	r1, r0
    strb	r1, [r7, #27]
    lsr	r3, r3, #6
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r7, #28]
    and	r0, r1
    orr	r0, r3
    strb	r0, [r7, #28]
    ldrh	r4, [r4, #50]
    lsl	r0, r4, #20
    lsr	r0, r0, #24
    and	r5, r0
    lsl	r5, r5, #1
    ldr	r0, =0xFFFFFE01
    ldrh	r2, [r7, #28]
    and	r0, r2
    orr	r0, r5
    strh	r0, [r7, #28]
    movs	r0, #1
    bl	PlaySfx
    bl	StartCommandMenu
    b	.L_case_2
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	PlaySfx
    b	.L_case_2
.L_skip_9:
    ldr	r0, =SysState
    movs	r1, #164
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r2, [r0, #0]
    movs	r0, #2
    and	r0, r2
    cmp	r0, #0
    beq	.L_case_2
    ldr	r1, =DuelFieldState
    movs	r0, #255
    lsl	r0, r0, #1
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_case_2
    movs	r0, #128
    lsl	r0, r0, #1
    and	r0, r2
    cmp	r0, #0
    bne	.L_case_2
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
