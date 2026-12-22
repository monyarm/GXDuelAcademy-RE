.file "costRockBombardment.S"
.thumb
CostRockBombardment:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #256
    add	r3, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r7, r0, r1
    ldrh	r1, [r7, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r1, =DuelState
    ldr	r1, [r1, #36]
    lsl	r1, r1, #13
    lsr	r1, r1, #24
    ldrh	r3, [r3, #0]
    lsl	r2, r3, #23
    lsr	r2, r2, #24
    bl	F_08018518
    movs	r0, #1
    b	.L_skip_3
    .ltorg
.L_skip:
    movs	r0, #1
    ldrb	r3, [r3, #0]
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_4
    movs	r0, #1
    b	.L_skip_3
.L_skip_4:
    ldr	r1, =str_select_5_s_7_monster_to_send_to_the_grav
.ifdef REGION_JP
    ldr	r0, =0x0000144C
.else
    ldr	r0, =0x00001478
.endif
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldrb	r1, [r3, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldr	r6, =card_number_to_id
    ldr	r5, =Duelist
    ldrh	r3, [r3, #0]
    lsl	r3, r3, #23
    lsr	r2, r3, #24
    movs	r1, #127
    and	r1, r2
    lsl	r2, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #4
    lsr	r4, r3, #24
    movs	r1, #128
    and	r1, r4
    lsl	r1, r1, #16
    lsr	r1, r1, #23
    ldr	r4, =DUELIST_SIZE
    mul	r1, r4
    add	r2, r2, r1
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r1, r2, #17
    lsr	r1, r1, #16
    add	r1, r1, r6
    ldrh	r2, [r1, #0]
    lsr	r3, r3, #24
    movs	r1, #18
    bl	FusionSummonDialogue
.L_skip_5:
    ldrh	r2, [r7, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r7, #0]
    movs	r0, #0
.L_skip_3:
    add	sp, #256
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
