.file "effectShallowGrave.S"
.thumb
EffectShallowGrave:
@ name: low confidence, shared by #4923; The Shallow Grave
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #4
    add	r7, r0, #0
    movs	r0, #8
    ldrb	r1, [r7, #2]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r3, =card_number_to_id
    ldr	r4, =Duelist
    ldrh	r5, [r7, #0]
    lsl	r6, r5, #23
    lsr	r1, r6, #24
    movs	r0, #127
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r6, #24
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldr	r1, =CARD_ORD_4923
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_3
    movs	r0, #30
    ldrb	r2, [r7, #1]
    and	r0, r2
    cmp	r0, #8
    beq	.L_skip_3
    movs	r0, #1
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r2, #59
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r2, =0x0000803B
.L_skip_4:
    lsr	r1, r6, #24
    add	r0, r2, #0
    movs	r2, #14
    bl	QueueActionParams
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r1, =EffectContext
    ldr	r2, =EffectContext_handler_step
    add	r0, r1, r2
    ldrb	r0, [r0, #0]
    sub	r0, #124
    add	r6, r1, #0
    cmp	r0, #4
    bls	.L_skip_5
    b	.L_skip_2
.L_skip_5:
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
.L_case_5:
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r4, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldr	r2, =0x000007C7
    add	r1, r6, r2
    strb	r0, [r1, #0]
    ldr	r4, =0x000007C6
    add	r1, r6, r4
    ldrb	r0, [r1, #0]
    sub	r0, #1
    strb	r0, [r1, #0]
.L_case_4:
    ldr	r0, =0x000007C7
    add	r6, r6, r0
    ldrb	r0, [r6, #0]
    bl	CountEmptyFieldSlots
    cmp	r0, #0
    bgt	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldrb	r0, [r6, #0]
    ldr	r5, =card_number_to_id
    ldrh	r1, [r7, #0]
    lsl	r2, r1, #23
    lsr	r3, r2, #24
    movs	r4, #127
    mov	sl, r4
    mov	r1, sl
    and	r1, r3
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    lsr	r4, r2, #24
    movs	r1, #128
    mov	r9, r1
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mov	r8, r4
    mov	r4, r8
    mul	r4, r1
    add	r1, r4, #0
    add	r3, r3, r1
    ldr	r1, =Duelist
    add	r3, r3, r1
    ldrh	r3, [r3, #36]
    lsl	r1, r3, #17
    lsr	r1, r1, #16
    add	r1, r1, r5
    ldrh	r1, [r1, #0]
    lsr	r2, r2, #24
    bl	CountEffectCandidates
    cmp	r0, #0
    ble	.L_skip_7
    ldrb	r0, [r6, #0]
    ldrh	r7, [r7, #0]
    lsl	r3, r7, #23
    lsr	r2, r3, #24
    mov	r1, sl
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r4, r3, #24
    mov	r1, r9
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    mov	r4, r8
    mul	r4, r1
    add	r1, r4, #0
    add	r2, r2, r1
    ldr	r1, =Duelist
    add	r2, r2, r1
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    lsr	r3, r3, #24
    movs	r1, #17
    bl	SetTargetSelectRequest
    movs	r0, #126
    b	.L_skip_8
    .ltorg
.L_case_3:
    ldr	r2, =0x00005656
    add	r0, r4, r2
    ldrh	r1, [r0, #0]
    movs	r0, #2
    bl	QueueActionParam
    movs	r0, #125
    b	.L_skip_8
    .ltorg
.L_case_2:
    lsl	r2, r5, #23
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r3, [r0, #0]
    ldr	r0, =CARD_ORD_4923
    cmp	r3, r0
    beq	.L_skip_9
    add	r0, #42
    cmp	r3, r0
    beq	.L_skip_10
    b	.L_skip_7
    .ltorg
.L_skip_9:
    ldr	r1, =0x000007C7
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    ldr	r2, =0x00005656
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    movs	r2, #0
    movs	r3, #16
    bl	RecordMonsterSet
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    ldr	r1, =0x000007C7
    add	r0, r6, r1
    ldrb	r0, [r0, #0]
    ldr	r2, =0x00005656
    add	r1, r4, r2
    ldrh	r1, [r1, #0]
    movs	r2, #48
    str	r2, [sp, #0]
    movs	r2, #1
    movs	r3, #0
    bl	RecordMonsterSummon
.L_skip_7:
    movs	r0, #124
    b	.L_skip_8
    .ltorg
.L_case:
    ldr	r0, =0x000007C7
    add	r1, r6, r0
    movs	r0, #1
    ldrb	r2, [r1, #0]
    sub	r0, r0, r2
    strb	r0, [r1, #0]
    ldr	r2, =0x0000562E
    add	r0, r4, r2
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #30
    lsr	r0, r0, #31
    ldrb	r1, [r1, #0]
    cmp	r1, r0
    beq	.L_skip_11
    movs	r0, #127
    b	.L_skip_8
    .ltorg
.L_skip_11:
    movs	r0, #100
    b	.L_skip_8
.L_skip_2:
    movs	r0, #0
.L_skip_8:
    add	sp, #4
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
