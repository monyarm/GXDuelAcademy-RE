.file "selectTargetEquip.S"
.thumb
SelectTargetEquip:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r0, #0
    ldrb	r1, [r6, #1]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    sub	r0, #1
    cmp	r0, #5
    bhi	.L_case_4
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
.L_case:
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    b	.L_skip
    .ltorg
.L_case_5:
    ldr	r3, =Duelist
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
.L_skip:
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_case_4
.L_case_3:
    movs	r0, #1
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
    lsr	r1, r2, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #17
    bl	IsUnionMonster
    cmp	r0, #0
    beq	.L_case_3
.L_case_4:
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    movs	r5, #0
    ldr	r0, =UnkRam_0202786B
    mov	r8, r0
    ldr	r1, =card_number_to_id
    lsl	r0, r4, #1
    add	r7, r0, r1
.L_loop:
    mov	r1, r8
    add	r0, r5, r1
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_3
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =CARD_MAHA_VAILO
    ldrh	r1, [r7, #0]
    cmp	r1, r0
    bne	.L_skip_3
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_case_3
.L_skip_3:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    movs	r5, #0
    ldr	r7, =UnkRam_0202786B
.L_loop_2:
    add	r0, r5, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_4
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_case_3
.L_skip_4:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_2
    movs	r5, #0
    ldr	r7, =TargetSelect
.L_loop_3:
    add	r0, r5, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_5
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    bne	.L_case_3
.L_skip_5:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    b	.L_case_3
    .ltorg
.L_skip_2:
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r2, [r4, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_6
    ldr	r0, =str_select_monster_to_equip
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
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
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r4, #0]
    b	.L_skip_7
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_8:
    ldr	r0, [pc, #60]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r6, #0
    add	r1, r4, #0
    bl	CallCanTarget
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_9
    add	r0, r6, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_case_3
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
.L_skip_7:
    movs	r0, #0
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
