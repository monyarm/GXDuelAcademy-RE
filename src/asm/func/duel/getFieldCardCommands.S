.file "getFieldCardCommands.S"
.thumb
GetFieldCardCommands:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    add	r6, r0, #0
    mov	r9, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    movs	r7, #0
    ldr	r4, =Duelist
    movs	r5, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r3, #128
    add	r0, r6, #0
    and	r0, r3
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r4, r1, r4
    ldr	r0, [r4, #48]
    lsl	r0, r0, #12
    lsr	r1, r0, #24
    and	r3, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    add	r0, r1, #0
    and	r5, r0
    cmp	r5, #5
    bne	.L_skip
    b	.L_skip_2
.L_skip:
    cmp	r5, #5
    bgt	.L_skip_3
    cmp	r5, #0
    bne	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    cmp	r5, #10
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    cmp	r5, #15
    beq	.L_skip_9
    b	.L_skip_6
.L_skip_9:
    cmp	r3, #0
    bne	.L_skip_10
    movs	r7, #2
    ldr	r1, =SaveData
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_11
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r4, r0, #17
    ldr	r1, =card_stats
    lsl	r0, r4, #2
    add	r5, r0, r1
    ldr	r1, [r5, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #22
    bne	.L_skip_11
    movs	r0, #224
    lsl	r0, r0, #12
    mov	r8, r0
    and	r1, r0
    lsr	r0, r1, #17
    cmp	r0, #5
    bne	.L_skip_11
    add	r0, r4, #0
    bl	FindCardEffect
    cmp	r0, #0
    blt	.L_skip_11
    add	r0, r4, #0
    bl	GetSpellSpeed
    cmp	r0, #1
    ble	.L_skip_11
    ldr	r0, [r5, #0]
    mov	r1, r8
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #1
    beq	.L_skip_11
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_SEBEKS_BLESSING
    cmp	r1, r0
    beq	.L_skip_11
    ldr	r0, =CARD_INFERNO_TEMPEST
    cmp	r1, r0
    beq	.L_skip_11
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r7, r0
.L_skip_11:
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r0, #2
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_12
    b	.L_skip_6
.L_skip_12:
    add	r0, r6, #0
    mov	r1, sl
    mov	r2, r9
    bl	GetHandCardCommands
    orr	r7, r0
    lsl	r0, r7, #16
    lsr	r7, r0, #16
    b	.L_skip_6
    .ltorg
.L_skip_10:
    movs	r0, #1
    bl	IsHandRevealed
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_14
.L_skip_13:
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_15
    b	.L_skip_6
.L_skip_15:
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r6, #255
    beq	.L_skip_16
    cmp	r3, #0
    bne	.L_skip_17
    add	r0, r6, #0
    mov	r1, sl
    mov	r2, r9
    bl	GetMonsterCommands
    movs	r1, #2
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_skip_16
.L_skip_17:
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_18
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_16
.L_skip_18:
    movs	r7, #2
.L_skip_16:
    ldr	r0, =0x0000135D
    movs	r1, #135
    lsl	r1, r1, #1
    str	r1, [sp, #0]
    movs	r1, #1
    str	r1, [sp, #4]
    movs	r1, #255
    movs	r2, #3
    movs	r3, #32
    bl	CountCardInZones
    cmp	r0, #0
    bne	.L_skip_19
    b	.L_skip_6
.L_skip_19:
    ldr	r0, =0x0000FFDF
    and	r7, r0
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r6, #255
    beq	.L_skip_6
    cmp	r3, #0
    bne	.L_skip_20
    add	r0, r6, #0
    mov	r1, sl
    mov	r2, r9
    bl	GetSpellTrapCommands
    movs	r1, #2
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r1, =SaveData
    movs	r0, #32
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_6
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r4, r0, #17
    add	r0, r4, #0
    bl	FindCardEffect
    cmp	r0, #0
    blt	.L_skip_6
    add	r0, r4, #0
    bl	GetSpellSpeed
    cmp	r0, #1
    ble	.L_skip_6
    ldr	r0, =card_stats
    lsl	r1, r4, #2
    add	r1, r1, r0
    ldr	r1, [r1, #0]
    movs	r0, #224
    lsl	r0, r0, #12
    and	r0, r1
    lsr	r0, r0, #17
    cmp	r0, #1
    beq	.L_skip_6
    movs	r0, #248
    lsl	r0, r0, #17
    and	r1, r0
    lsr	r0, r1, #20
    cmp	r0, #20
    bls	.L_skip_6
    ldr	r0, =card_number_to_id
    lsl	r1, r4, #1
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =CARD_SEBEKS_BLESSING
    cmp	r1, r0
    beq	.L_skip_6
    ldr	r0, =CARD_INFERNO_TEMPEST
    cmp	r1, r0
    beq	.L_skip_6
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    orr	r7, r0
    b	.L_skip_6
    .ltorg
.L_skip_20:
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    blt	.L_skip_14
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    bne	.L_skip_6
    b	.L_skip_14
    .ltorg
.L_skip_8:
    cmp	r6, #255
    beq	.L_skip_6
    cmp	r3, #0
    bne	.L_skip_21
    add	r0, r6, #0
    mov	r1, sl
    mov	r2, r9
    bl	GetSpellTrapCommands
    movs	r1, #2
    orr	r0, r1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    b	.L_skip_6
.L_skip_21:
    add	r0, r4, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_6
.L_skip_14:
    movs	r7, #2
.L_skip_6:
    movs	r1, #14
    mov	r0, sl
    and	r0, r1
    cmp	r0, #2
    beq	.L_skip_22
    ldr	r0, =0x0000EF83
    and	r7, r0
.L_skip_22:
    add	r0, r7, #0
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
