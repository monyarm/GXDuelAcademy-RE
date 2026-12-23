.file "selectTargetFieldMonster.S"
.thumb
SelectTargetFieldMonster:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r0, r1
    ldr	r3, [r2, #0]
    lsl	r0, r3, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    movs	r7, #0
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r1, =card_number_to_id
    mov	r9, r1
    mov	sl, r2
.L_loop_2:
    movs	r5, #0
.L_loop:
    movs	r0, #11
    mul	r0, r7
    add	r0, r5, r0
    ldr	r1, =TargetSelect - Duelist
    add	r1, r8
    add	r0, r0, r1
    ldrb	r6, [r0, #0]
    cmp	r6, #255
    bne	.L_skip_3
    b	.L_skip_4
.L_skip_3:
    add	r0, r4, #0
    add	r1, r6, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_5
    b	.L_skip_4
.L_skip_5:
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldrh	r0, [r4, #0]
    lsl	r2, r0, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #1
    bl	F_08072D44
    add	r1, r0, #0
    cmp	r1, #255
    beq	.L_skip_7
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_7:
    ldrh	r1, [r4, #0]
    lsl	r2, r1, #23
    lsr	r2, r2, #24
    add	r0, r4, #0
    movs	r1, #0
    bl	F_08072D44
    add	r1, r0, #0
    cmp	r1, #255
    beq	.L_skip_9
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_9:
    add	r0, r4, #0
    add	r1, r6, #0
    bl	SelectEffectTarget
.L_skip_8:
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_6:
    ldrh	r4, [r4, #0]
    lsl	r3, r4, #23
    lsr	r1, r3, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r3, r1, #0
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_KAISER_GLIDER
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_11
    ldr	r0, =CARD_TRIBUTE_TO_THE_DOOMED
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_13
    ldr	r0, =CARD_MAN_EATER_BUG
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #40
    cmp	r1, r0
    beq	.L_skip_10
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =CARD_MICHIZURE
    cmp	r1, r0
    beq	.L_skip_12
    ldr	r0, =0x000014CB
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r0, =CARD_COMPULSORY_EVACUATION_DEVICE
    cmp	r1, r0
    beq	.L_skip_10
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =CARD_NEWDORIA
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #169
    b	.L_skip_15
    .ltorg
.L_skip_16:
    ldr	r0, =CARD_WHITE_NINJA
    cmp	r1, r0
    beq	.L_skip_12
    cmp	r1, r0
    bgt	.L_skip_17
    ldr	r0, =0x00001773
.L_skip_15:
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =CARD_ELEMENTAL_HERO_THUNDER_GIANT
    cmp	r1, r0
    bne	.L_skip_14
.L_skip_12:
    ldr	r0, =str_select_monster_to_destroy
    bl	AskQuestion
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r0, =str_select_monster_to_return_to_the_hand
    bl	AskQuestion
    b	.L_skip_18
    .ltorg
.L_skip_14:
    ldr	r0, =str_select_1_monster_as_a_target
    bl	AskQuestion
.L_skip_18:
    mov	r0, sl
    ldr	r2, [r0, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    mov	r1, sl
    str	r0, [r1, #0]
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    bgt	.L_skip_20
    b	.L_loop
.L_skip_20:
    add	r7, #1
    cmp	r7, #1
    bgt	.L_skip_21
    b	.L_loop_2
.L_skip_21:
    b	.L_skip_8
.L_skip_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
    ldr	r0, =0xFFFC03FF
    and	r3, r0
    str	r3, [r2, #0]
    b	.L_skip_19
    .ltorg
.L_skip_22:
    ldr	r0, [pc, #64]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_23
    add	r0, r4, #0
    add	r1, r5, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_23
    b	.L_skip_8
.L_skip_23:
    movs	r0, #3
    bl	PlaySfx
.L_skip_19:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
    lsl	r0, r6, #3
    lsl	r0, r6, #3
    .ltorg
