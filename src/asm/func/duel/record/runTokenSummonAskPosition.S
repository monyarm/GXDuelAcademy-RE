.file "runTokenSummonAskPosition.S"
.thumb
RunTokenSummonAskPosition:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r7, =MonsterRecord
    movs	r0, #94
    add	r0, r0, r7
    mov	sl, r0
    ldrh	r1, [r0, #0]
    lsl	r0, r1, #19
    lsr	r4, r0, #25
    cmp	r4, #0
    beq	.L_skip
    cmp	r4, #1
    bne	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldrb	r2, [r7, #3]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    ldrb	r2, [r7, #2]
    movs	r1, #8
    bl	TriggerCardEffectEvent
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r6, =Duelist
    ldrb	r1, [r7, #2]
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r4, #128
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r3, =DUELIST_SIZE
    mov	r9, r3
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    add	r2, r2, r6
    ldr	r3, =0x00007FFF
    add	r1, r3, #0
    ldrh	r0, [r7, #0]
    and	r1, r0
    ldr	r0, =0xFFFF8000
    ldrh	r3, [r2, #36]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #36]
    ldrb	r1, [r7, #2]
    add	r0, r5, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    add	r0, r4, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    add	r2, r2, r6
    ldr	r3, =token_records_lookup
    mov	r8, r3
    ldrh	r0, [r7, #0]
    sub	r0, #1
    lsl	r0, r0, #4
    add	r0, r8
    add	r2, #48
    movs	r3, #31
    ldrh	r0, [r0, #8]
    lsr	r1, r0, #8
    and	r1, r3
    movs	r0, #32
    neg	r0, r0
    ldrb	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strb	r0, [r2, #0]
    ldrb	r2, [r7, #2]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r0, [r7, #0]
    sub	r0, #1
    lsl	r0, r0, #4
    add	r0, r8
    add	r1, #48
    ldrb	r0, [r0, #8]
    lsl	r2, r0, #5
    movs	r0, #31
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    ldrb	r2, [r7, #2]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r1, r1, r6
    ldrh	r0, [r7, #0]
    sub	r0, #1
    lsl	r0, r0, #4
    add	r0, r8
    add	r1, #49
    movs	r2, #15
    ldrb	r0, [r0, #10]
    and	r2, r0
    movs	r0, #16
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r1, #0]
    ldrb	r2, [r7, #2]
    add	r0, r5, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    add	r0, r4, #0
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    add	r0, r6, #0
    add	r0, #40
    add	r1, r1, r0
    ldrh	r0, [r7, #0]
    sub	r0, #1
    lsl	r0, r0, #4
    add	r0, r8
    ldrh	r0, [r0, #12]
    str	r0, [r1, #0]
    ldrb	r0, [r7, #2]
    and	r5, r0
    lsl	r1, r5, #2
    add	r1, r1, r5
    lsl	r1, r1, #4
    and	r4, r0
    lsl	r4, r4, #24
    lsr	r4, r4, #31
    mov	r0, r9
    mul	r0, r4
    add	r1, r1, r0
    add	r6, #44
    add	r1, r1, r6
    ldrh	r0, [r7, #0]
    sub	r0, #1
    lsl	r0, r0, #4
    add	r0, r8
    ldrh	r0, [r0, #14]
    str	r0, [r1, #0]
    ldr	r0, =str_select_card_position
    ldrb	r1, [r7, #2]
    ldrb	r7, [r7, #5]
    lsl	r2, r7, #30
    lsr	r2, r2, #31
    bl	AskCardPositionDialogue
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =PromptState
    ldr	r1, =PromptState_answer
    add	r0, r0, r1
    movs	r1, #1
    ldrh	r0, [r0, #0]
    and	r1, r0
    lsl	r1, r1, #2
    movs	r5, #5
    neg	r5, r5
    ldrb	r2, [r7, #5]
    and	r5, r2
    orr	r5, r1
    strb	r5, [r7, #5]
    ldrb	r3, [r7, #3]
    lsl	r0, r3, #31
    movs	r6, #33
    cmp	r0, #0
    beq	.L_skip_5
    ldr	r6, =0x00008021
.L_skip_5:
    ldrb	r0, [r7, #0]
    lsl	r1, r0, #8
    ldrb	r2, [r7, #2]
    orr	r1, r2
    ldrh	r0, [r7, #4]
    lsr	r2, r0, #1
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    and	r2, r4
    lsl	r2, r2, #15
    lsr	r3, r3, #1
    mov	r8, r3
    add	r0, r4, #0
    ldrb	r3, [r7, #4]
    and	r0, r3
    lsl	r0, r0, #7
    mov	r3, r8
    orr	r0, r3
    lsl	r0, r0, #24
    lsr	r0, r0, #24
    movs	r3, #63
    and	r0, r3
    lsl	r0, r0, #4
    orr	r2, r0
    movs	r0, #8
    orr	r2, r0
    lsl	r0, r5, #29
    lsr	r0, r0, #31
    and	r0, r4
    lsl	r0, r0, #2
    orr	r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    bl	QueueActionParams
    ldrb	r1, [r7, #3]
    lsl	r0, r1, #31
    movs	r2, #3
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r2, =0x00008003
.L_skip_6:
    ldrb	r1, [r7, #2]
    add	r0, r2, #0
    bl	QueueActionParam
.L_skip_4:
    mov	r3, sl
    ldrh	r2, [r3, #0]
    lsl	r1, r2, #19
    lsr	r1, r1, #25
    add	r1, #1
    movs	r0, #127
    and	r1, r0
    lsl	r1, r1, #6
    ldr	r0, =0xFFFFE03F
    and	r0, r2
    orr	r0, r1
    strh	r0, [r3, #0]
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
