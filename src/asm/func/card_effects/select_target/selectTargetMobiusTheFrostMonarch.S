.file "selectTargetMobiusTheFrostMonarch.S"
.thumb
SelectTargetMobiusTheFrostMonarch:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #4
    add	r7, r0, #0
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
    .word .L_case_2
    .word .L_case_5
.L_case:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r7, #8]
    and	r0, r1
    strb	r0, [r7, #8]
    movs	r0, #1
    ldrb	r2, [r7, #0]
    and	r0, r2
    cmp	r0, #0
    beq	.L_skip_3
    movs	r2, #0
    ldr	r0, =Duelist
    mov	r8, r0
.L_loop_2:
    movs	r6, #0
    movs	r0, #11
    add	r1, r2, #0
    mul	r1, r0
    ldr	r0, =TargetSelect - Duelist
    add	r0, r8
    add	r5, r1, r0
.L_loop:
    ldrb	r4, [r5, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    str	r2, [sp, #0]
    bl	CallCanTarget
    ldr	r2, [sp, #0]
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r7, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    movs	r0, #15
    ldrb	r1, [r7, #8]
    and	r0, r1
    ldr	r2, [sp, #0]
    cmp	r0, #2
    beq	.L_skip_5
.L_skip_4:
    add	r5, #1
    add	r6, #1
    cmp	r6, #10
    ble	.L_loop
    add	r2, #1
    cmp	r2, #1
    ble	.L_loop_2
.L_skip_5:
    movs	r0, #1
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldr	r0, =str_will_you_destroy_a_spell_trap_card_on_th
.L_loop_6:
    bl	AskYesOrNoQuestion
.L_loop_3:
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
    b	.L_skip_7
    .ltorg
.L_case_2:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r0, =str_select_spell_trap_card_to_destroy
    bl	AskQuestion
    b	.L_loop_3
    .ltorg
.L_case_3:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
.L_loop_7:
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r2, r1
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC03FF
    and	r1, r2
    str	r1, [r0, #0]
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, [pc, #92]
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r4, =Duelist
    ldr	r2, =0x00005668
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    mov	r8, r0
    add	r0, r7, #0
    mov	r1, r8
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_9
    add	r0, r7, #0
    mov	r1, r8
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_9
    movs	r6, #0
    mov	r9, r4
.L_loop_5:
    movs	r5, #5
    movs	r0, #11
    mul	r0, r6
    add	r0, r9
    ldr	r1, =0x00005615
    add	r4, r0, r1
.L_loop_4:
    ldrb	r1, [r4, #0]
    cmp	r1, #255
    beq	.L_skip_10
    cmp	r1, r8
    beq	.L_skip_10
    add	r0, r7, #0
    bl	CallCanTarget
    cmp	r0, #0
    bne	.L_skip_11
.L_skip_10:
    add	r4, #1
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_4
    add	r6, #1
    cmp	r6, #1
    ble	.L_loop_5
    b	.L_skip_5
    lsl	r6, r7, #3
    lsl	r6, r7, #3
    .ltorg
.L_case_4:
    ldr	r0, =str_will_you_destroy_another_spell_trap_card
    b	.L_loop_6
    .ltorg
.L_case_5:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_7
    ldr	r0, =0x00FE00FE
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =Duelist
    ldr	r2, =0x00005668
    add	r0, r0, r2
    ldrb	r4, [r0, #0]
    add	r0, r7, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_9
    ldrb	r0, [r7, #9]
    cmp	r0, r4
    beq	.L_skip_9
    add	r0, r7, #0
    add	r1, r4, #0
    bl	SelectEffectTarget
    cmp	r0, #0
    beq	.L_skip_9
    b	.L_skip_5
.L_skip_9:
    movs	r0, #3
    bl	PlaySfx
    b	.L_skip_2
    .ltorg
.L_skip_11:
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
.L_skip_7:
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
.L_skip_2:
    movs	r0, #0
.L_skip_6:
    add	sp, #4
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
