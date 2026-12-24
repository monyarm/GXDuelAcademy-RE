.file "processTargetSelectRequest.S"
.thumb
ProcessTargetSelectRequest:
    push	{r4, lr}
    ldr	r1, =Duelist
    ldr	r2, =0x00005641
    add	r0, r1, r2
    ldrb	r3, [r0, #0]
    movs	r0, #2
    and	r0, r3
    add	r2, r1, #0
    cmp	r0, #0
    bne	.L_skip
.L_case_6:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #5
    and	r0, r3
    cmp	r0, #5
    bne	.L_skip_2
    ldr	r0, =DuelEngine
    ldr	r3, =0x00000351
    add	r0, r0, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r1, =0x00005640
    add	r0, r2, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #26
    sub	r0, #1
    cmp	r0, #28
    bhi	.L_case_6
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
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
    .word .L_case_11
    .word .L_case_6
    .word .L_case_6
    .word .L_case_12
    .word .L_case_6
    .word .L_case_13
    .word .L_case_14
    .word .L_case_15
    .word .L_case_16
    .word .L_case_17
    .word .L_case_18
    .word .L_case_19
    .word .L_case_20
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_6
    .word .L_case_21
.L_case:
    ldr	r3, =0x00005641
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    add	r3, #3
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r4, [r2, #0]
    movs	r2, #1
    and	r2, r4
    movs	r3, #2
    and	r3, r4
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    bl	F_0806B408
    b	.L_skip_4
    .ltorg
.L_case_2:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    ldr	r3, =0x00005644
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r4, [r2, #0]
    movs	r2, #1
    and	r2, r4
    movs	r3, #2
    and	r3, r4
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    bl	F_0806B5D0
    b	.L_skip_4
    .ltorg
.L_case_3:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    ldr	r3, =0x00005644
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r2, [r2, #0]
    bl	F_0806B79C
    b	.L_skip_4
    .ltorg
.L_case_4:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	F_0806B8A0
    b	.L_skip_4
    .ltorg
.L_case_5:
    ldr	r3, =0x00005641
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    add	r3, #3
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r2, [r2, #0]
    bl	BanishRandomHandCards
    b	.L_skip_4
    .ltorg
.L_case_17:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	CallCoinToss
    b	.L_skip_4
    .ltorg
.L_case_18:
    ldr	r3, =0x00005641
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	TossThreeCoins
    b	.L_skip_4
    .ltorg
.L_case_8:
    bl	F_0806A8D4
    b	.L_skip_4
.L_case_9:
    bl	AskCardType
    b	.L_skip_4
.L_case_10:
    bl	AskTypeStep
    b	.L_skip_4
.L_case_11:
    bl	AskAttributeStep
    b	.L_skip_4
.L_case_19:
    bl	ShowCardToPlayer
    b	.L_skip_4
.L_case_20:
    bl	AskForMagicArmShieldTarget
    b	.L_skip_4
.L_case_21:
    bl	AskAboutGilasaurus
    b	.L_skip_4
.L_case_7:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    ldr	r3, =0x00005644
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r2, [r2, #0]
    bl	F_0806BDE8
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_12:
    bl	F_0806BC54
    b	.L_skip_4
.L_case_13:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    ldr	r3, =0x00005644
    add	r1, r2, r3
    ldrh	r1, [r1, #0]
    add	r3, #2
    add	r2, r2, r3
    ldrh	r2, [r2, #0]
    bl	F_0806AD8C
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_14:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	F_0806AEC4
    b	.L_skip_4
    .ltorg
.L_case_15:
    ldr	r3, =0x00005641
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	F_0806B104
    b	.L_skip_4
    .ltorg
.L_case_16:
    ldr	r1, =0x00005641
    add	r0, r2, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #29
    lsr	r0, r0, #31
    bl	F_0806B1E0
.L_skip_4:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
.L_skip_3:
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r1, =Duelist
    ldr	r2, =0x00005641
    add	r4, r1, r2
    movs	r0, #5
    ldrb	r3, [r4, #0]
    and	r0, r3
    cmp	r0, #1
    bne	.L_skip_6
    ldr	r0, =0x0000F0A2
    add	r2, #21
    add	r1, r1, r2
    movs	r2, #16
    bl	QueueDuelCommand
.L_skip_6:
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r4, #0]
    and	r0, r3
    strb	r0, [r4, #0]
    bl	PlayDuelMusic
.L_skip_5:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
