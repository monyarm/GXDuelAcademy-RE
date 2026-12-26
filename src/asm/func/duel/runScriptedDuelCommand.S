.file "runScriptedDuelCommand.S"
.thumb
RunScriptedDuelCommand:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =ScriptedDuel
    ldr	r0, [r0, #0]
    cmp	r0, #0
    bne	.L_skip
.L_loop:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldrh	r1, [r0, #0]
    ldrh	r5, [r0, #2]
    ldrh	r6, [r0, #4]
    ldrh	r0, [r0, #6]
    mov	ip, r0
    ldr	r0, =0x00000101
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    cmp	r1, #7
    beq	.L_skip_4
    cmp	r1, #7
    bgt	.L_skip_5
    cmp	r1, #0
    beq	.L_loop
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    cmp	r1, #34
    beq	.L_skip_7
    cmp	r1, #86
    beq	.L_skip_7
    b	.L_skip_6
.L_skip_3:
    ldr	r0, =0x00000209
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #5
    cmp	r1, r0
    beq	.L_skip_10
    add	r0, #1
    cmp	r1, r0
    beq	.L_skip_11
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x0000020A
    cmp	r1, r0
    beq	.L_skip_12
    add	r0, #10
    cmp	r1, r0
    beq	.L_skip_13
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    add	r0, r6, #0
    bl	FindDeckEventText
    add	r4, r0, #0
    cmp	r4, #0
    bne	.L_skip_14
    ldr	r0, =str_d_tut_script_c
    movs	r1, #211
    lsl	r1, r1, #1
    ldr	r2, =str_ltutormsg_is_not_null
    movs	r3, #1
    bl	AgbAssert
.L_skip_14:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	ShowDuelistSpeech
    b	.L_skip_15
    .ltorg
.L_skip_4:
    movs	r0, #1
    and	r5, r0
    lsl	r2, r5, #7
    movs	r0, #127
    and	r6, r0
    orr	r2, r6
    mov	r0, ip
    lsl	r1, r0, #24
    lsr	r1, r1, #16
    orr	r1, r2
    movs	r0, #7
    bl	QueueActionParam
    b	.L_skip_15
.L_skip_7:
    add	r0, r1, #0
    add	r1, r5, #0
    movs	r2, #1
    bl	QueueActionParams
    b	.L_skip_15
.L_skip_10:
    add	r0, r5, #0
    bl	ShowCardDetailsAt
    b	.L_skip_15
.L_skip_11:
    movs	r7, #255
    and	r7, r5
    ldr	r4, =Duelist
    movs	r3, #127
    add	r0, r5, #0
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r5, r0
    asr	r2, r5, #7
    ldr	r0, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #15
    bne	.L_skip_16
    movs	r1, #128
    lsl	r1, r1, #14
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    movs	r1, #128
    lsl	r1, r1, #15
.L_skip_17:
    orr	r1, r7
    mov	r2, ip
    lsl	r0, r2, #16
    orr	r6, r0
    add	r0, r1, #0
    add	r1, r6, #0
    bl	TriggerCardEffectEventAtLocation
    b	.L_skip_15
.L_skip_12:
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    movs	r1, #255
    lsl	r1, r1, #16
    orr	r6, r1
    add	r1, r5, #0
    add	r2, r6, #0
    mov	r3, ip
    bl	RecordNormalSummon
    b	.L_skip_15
.L_skip_8:
    add	r0, r5, #0
    add	r1, r6, #0
    movs	r2, #0
    movs	r3, #0
    bl	RequestDiscard
    b	.L_skip_15
.L_skip_13:
    ldr	r1, =Duelist
    movs	r0, #1
    and	r5, r0
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r3
    lsl	r2, r5, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    b	.L_skip_15
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r0, r1, #0
    add	r1, r5, #0
    add	r2, r6, #0
    mov	r3, ip
    bl	QueueActionParams3
.L_skip_15:
    ldr	r1, =ScriptedDuel
    ldr	r0, [r1, #0]
    add	r0, #8
    str	r0, [r1, #0]
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
