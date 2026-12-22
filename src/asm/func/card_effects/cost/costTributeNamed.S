.file "costTributeNamed.S"
.thumb
CostTributeNamed:
@ name: low confidence, shared by Dedication through Light and Darkness; Knight's Title; Ultra Evolution Pill
    push	{r4, r5, lr}
    sub	sp, #128
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    ldrh	r5, [r5, #0]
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
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =CARD_DEDICATION_THROUGH_LIGHT_AND_DARKNESS
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #150
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =CARD_ULTRA_EVOLUTION_PILL
    cmp	r1, r0
    beq	.L_skip_5
    b	.L_skip_4
    .ltorg
.L_skip_2:
    ldr	r4, =str_offer_5_s_7_on_the_field
    ldr	r0, =CARD_DARK_MAGICIAN
    bl	CardIdToNumber
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r1, =str_select_5_s_7_monster_to_offer
.ifdef REGION_JP
    ldr	r0, =0x0000375A
.else
    ldr	r0, =0x00003592
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
.L_skip_4:
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =Duelist
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	CallCanTarget
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #1
    ldrb	r1, [r5, #0]
    and	r0, r1
    movs	r1, #1
    cmp	r0, #0
    beq	.L_skip_8
    ldr	r1, =0x00008001
.L_skip_8:
    add	r0, r1, #0
    add	r1, r4, #0
    bl	QueueActionParam
    ldrb	r1, [r5, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r5, [r5, #0]
    lsl	r2, r5, #23
    lsr	r2, r2, #24
    add	r1, r4, #0
    bl	F_080184EC
    movs	r0, #1
    b	.L_skip_9
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_7:
    movs	r0, #3
    bl	PlaySfx
.L_skip_6:
    movs	r0, #0
.L_skip_9:
    add	sp, #128
    pop	{r4, r5}
    pop	{r1}
    bx	r1
