.file "selectTargetCut4839.S"
.thumb
SelectTargetCut4839:
@ used only by cut card 4839 (Two-Pronged Attack); names from the Konami card id (YGOPRODeck)
    push	{r4, lr}
    add	r4, r0, #0
    ldr	r1, =EffectContext
    movs	r2, #248
    lsl	r2, r2, #3
    add	r0, r1, r2
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    add	r2, r1, #0
    cmp	r0, #5
    bls	.L_skip
    b	.L_skip_2
.L_skip:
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
    ldr	r0, =str_select_your_1st_monster
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_2:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_case_3:
    ldr	r0, =str_select_your_2nd_monster
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_6
    .ltorg
.L_case_4:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r1, [r0, #0]
    ldrb	r0, [r4, #9]
    cmp	r0, r1
    beq	.L_skip_7
    add	r0, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_5
.L_case_5:
    ldr	r0, =str_select_opponents_monster_to_destroy
    bl	AskQuestion
.L_skip_3:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
.L_skip_6:
    ldr	r3, [r2, #0]
    lsl	r1, r3, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r3
    orr	r0, r1
    str	r0, [r2, #0]
.L_skip_5:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_case_6:
    .hword 0x4908
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
.L_skip_4:
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r0, #0]
    b	.L_skip_5
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_8:
    movs	r1, #240
    lsl	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080516E8
    cmp	r0, #0
    beq	.L_skip_5
.L_skip_2:
    movs	r0, #1
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
