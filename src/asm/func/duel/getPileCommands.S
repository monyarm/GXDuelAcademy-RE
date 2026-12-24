.file "getPileCommands.S"
.thumb
GetPileCommands:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #24
    add	r3, r1, #0
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    add	r1, r6, #0
    movs	r4, #0
    cmp	r2, #11
    beq	.L_skip
    cmp	r2, #12
    beq	.L_skip_2
    b	.L_skip_3
.L_skip_2:
    ldr	r2, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    cmp	r3, #0
    bne	.L_skip_4
    ldr	r1, =Duelist
    ldr	r0, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r1, r1, r0
    movs	r5, #2
    add	r0, r5, #0
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    ldr	r1, =DuelProgress
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_4
    add	r0, r6, #0
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r0, r0
    asr	r4, r0, #31
    movs	r0, #128
    lsl	r0, r0, #3
    and	r4, r0
.L_skip_4:
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r2, r0
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_5
    b	.L_skip_3
.L_skip_5:
    cmp	r3, #0
    beq	.L_skip_6
    b	.L_skip_3
.L_skip_6:
    movs	r0, #2
    orr	r4, r0
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r2, =Duelist
    ldrh	r5, [r2, #30]
    movs	r0, #254
    lsl	r0, r0, #3
    and	r0, r5
    cmp	r0, #0
    bne	.L_skip_7
    b	.L_skip_3
.L_skip_7:
    cmp	r3, #0
    beq	.L_skip_8
    b	.L_skip_3
.L_skip_8:
    movs	r0, #10
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip_9
    b	.L_skip_10
.L_skip_9:
    ldr	r3, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #0
    beq	.L_skip_11
    b	.L_skip_10
.L_skip_11:
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_12
    cmp	r0, #4
    beq	.L_skip_12
    b	.L_skip_10
.L_skip_12:
    movs	r6, #0
    lsl	r0, r5, #21
    lsr	r0, r0, #25
    cmp	r4, r0
    bge	.L_skip_13
    add	r5, r2, #0
    ldr	r7, =card_number_to_id
.L_loop:
    ldr	r1, =0x000029A4
    add	r0, r5, r1
    add	r0, r6, r0
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_XYZ_DRAGON_CANNON
    cmp	r1, r0
    beq	.L_skip_14
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #3
    cmp	r1, r0
    beq	.L_skip_14
    b	.L_skip_16
    .ltorg
.L_skip_15:
    ldr	r0, =CARD_YZ_TANK_DRAGON
    cmp	r1, r0
    bgt	.L_skip_16
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_16
.L_skip_14:
    movs	r0, #127
    and	r0, r3
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r3, r0
    lsl	r0, r3, #16
    lsr	r0, r0, #23
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #17
    movs	r0, #0
    bl	HasDragonCannonMaterials
    cmp	r0, #0
    beq	.L_skip_16
    movs	r0, #0
    bl	CanPlayerSpecialSummon
    cmp	r0, #0
    beq	.L_skip_16
    movs	r2, #128
    lsl	r2, r2, #5
    add	r0, r2, #0
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_16:
    add	r6, #1
    ldrh	r3, [r5, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip_13:
    bl	GetFieldSpell
    ldr	r1, =CARD_FUSION_GATE
    cmp	r0, r1
    bne	.L_skip_10
    mov	r1, sp
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    bl	GetFieldSpellLocation
    mov	r2, sp
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #1
    ldr	r1, =0xFFFFFE01
    ldrh	r3, [r2, #0]
    and	r1, r3
    orr	r1, r0
    strh	r1, [r2, #0]
    ldr	r0, =Duelist
    ldr	r1, =TargetSelect - Duelist + TargetSelect_unk_1E_0
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r0, #2
    beq	.L_skip_17
    cmp	r0, #4
    bne	.L_skip_10
.L_skip_17:
    mov	r0, sp
    movs	r1, #0
    bl	ConditionFusion
    cmp	r0, #0
    beq	.L_skip_10
    movs	r2, #128
    lsl	r2, r2, #4
    add	r0, r2, #0
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_10:
    movs	r0, #2
    orr	r4, r0
    lsl	r0, r4, #16
    lsr	r4, r0, #16
.L_skip_3:
    add	r0, r4, #0
    add	sp, #24
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
