.file "selectTargetSpellTrap.S"
.thumb
SelectTargetSpellTrap:
    push	{r4, r5, r6, r7, lr}
    add	r5, r0, #0
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    movs	r4, #5
    ldr	r6, =Duelist
    ldr	r7, =card_number_to_id
.L_loop:
    ldr	r1, =TargetSelect - Duelist
    add	r0, r6, r1
    add	r0, r4, r0
    ldrb	r3, [r0, #0]
    cmp	r3, #255
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r3, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_BURNING_LAND
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #13
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_5
    ldr	r0, =0x00001102
    b	.L_skip_6
    .ltorg
.L_skip_5:
    movs	r0, #160
    lsl	r0, r0, #5
    b	.L_skip_6
.L_skip_4:
    ldr	r0, =CARD_BLIND_DESTRUCTION
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #44
.L_skip_6:
    cmp	r1, r0
    beq	.L_skip_3
    b	.L_skip_2
    .ltorg
.L_skip_7:
    ldr	r0, =CARD_THE_FIRST_SARCOPHAGUS
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #16
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    add	r0, r5, #0
    add	r1, r3, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_2:
    add	r4, #1
    cmp	r4, #9
    ble	.L_loop
    movs	r4, #5
    ldr	r6, =TargetSelect
.L_loop_2:
    add	r0, r4, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_9
    add	r0, r5, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_9:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_2
    movs	r4, #5
    ldr	r6, =UnkRam_0202786B
.L_loop_3:
    add	r0, r4, r6
    ldrb	r1, [r0, #0]
    cmp	r1, #255
    beq	.L_skip_10
    add	r0, r5, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_10:
    add	r4, #1
    cmp	r4, #10
    ble	.L_loop_3
.L_skip_8:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_11
    ldr	r0, =str_select_spell_trap_card_to_destroy
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r2, [r4, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r4, #0]
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_13
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_12
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_13:
    ldr	r0, [pc, #52]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_12
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_14
    add	r0, r5, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_skip_8
.L_skip_14:
    movs	r0, #3
    bl	PlaySfx
.L_skip_12:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r6, r7, #3
    lsl	r6, r7, #3
    .ltorg
