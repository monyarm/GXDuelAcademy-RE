.file "selectTargetBurstBreath.S"
.thumb
SelectTargetBurstBreath:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_14
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    ldr	r0, =str_select_your_monster_to_offer
    bl	AskQuestion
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
    b	.L_skip_15
    .ltorg
.L_skip_14:
    movs	r0, #240
    bl	PickFieldLocation
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r0, =Duelist
    mov	r8, r0
    ldr	r0, =0x00005668
    add	r0, r8
    ldrb	r7, [r0, #0]
    add	r0, r6, #0
    add	r1, r7, #0
    bl	CanTargetBurstBreath
    cmp	r0, #0
    beq	.L_skip_16
    ldrb	r1, [r6, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r1, [r6, #0]
    lsl	r3, r1, #23
    lsr	r2, r3, #24
    movs	r1, #127
    mov	r9, r1
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r3, r3, #24
    movs	r5, #128
    add	r1, r5, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #36]
    lsl	r2, r2, #17
    lsr	r2, r2, #17
    add	r1, r7, #0
    bl	TributeCard
    add	r0, r7, #0
    mov	r1, r9
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    and	r7, r5
    asr	r0, r7, #7
    mul	r0, r4
    add	r1, r1, r0
    mov	r0, r8
    add	r2, r1, r0
    add	r0, r2, #0
    add	r0, #51
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    cmp	r0, #0
    bge	.L_skip_17
    mov	r0, r8
    add	r0, #40
    add	r0, r1, r0
    ldr	r1, [r0, #0]
    add	r0, r6, #0
    bl	AddEffectTargetU16
    b	.L_skip_18
    .ltorg
.L_skip_17:
    ldr	r1, =card_stats
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #1
    add	r0, r6, #0
    bl	AddEffectTargetU16
.L_skip_18:
    movs	r0, #1
    b	.L_return_3
    .ltorg
.L_skip_16:
    movs	r0, #3
    bl	PlaySfx
.L_skip_15:
    movs	r0, #0
.L_return_3:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
