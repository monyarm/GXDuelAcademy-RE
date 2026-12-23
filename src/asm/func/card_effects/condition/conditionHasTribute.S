.file "conditionHasTribute.S"
.thumb
ConditionHasTribute:
@ name: low confidence, shared by #4268; #4889; Cannon Soldier; Catapult Turtle; Man-Thro' Tro'; Monster Gate
    push	{r4, r5, r6, lr}
    add	r6, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r0, [r6, #0]
    lsl	r5, r0, #23
    lsr	r1, r5, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r5, #24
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
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_ORD_4268
    cmp	r1, r0
    beq	.L_skip
    ldr	r0, =CARD_ORD_4889
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrb	r6, [r6, #0]
    lsl	r0, r6, #31
    lsr	r0, r0, #31
    lsr	r1, r5, #24
    add	r3, r1, #0
    b	.L_skip_4
.L_skip_2:
    ldrb	r0, [r6, #0]
    lsl	r1, r0, #31
    lsr	r1, r1, #31
    movs	r0, #1
    sub	r0, r0, r1
    lsr	r3, r5, #24
    movs	r1, #255
    movs	r2, #3
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_3:
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r6, [r6, #0]
    lsl	r3, r6, #23
    lsr	r3, r3, #24
    movs	r1, #255
.L_skip_4:
    movs	r2, #3
    bl	CountOtherTributableMonsters
    cmp	r0, #0
    beq	.L_skip_5
    movs	r0, #1
    b	.L_return
.L_skip_5:
    movs	r0, #0
.L_return:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
