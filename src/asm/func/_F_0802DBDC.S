.file "_F_0802DBDC.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #1
    beq	.L_skip_2
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =str_select_equip_card_to_send_to_the_graveya
    bl	AskQuestion
    ldrh	r2, [r5, #0]
    lsl	r1, r2, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r2
    orr	r0, r1
    strh	r0, [r5, #0]
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x000E000E
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_0802A9EC
    cmp	r0, #0
    beq	.L_skip_4
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrh	r4, [r4, #0]
    lsl	r2, r4, #23
    lsr	r2, r2, #24
    add	r1, r5, #0
    bl	F_08018518
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_4:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_3:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    ldr	r2, =PlayerDuelData
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    ldr	r1, =0x00002B08
    mul	r1, r0
    add	r1, r1, r2
    ldr	r0, =0x00002AA6
    add	r1, r1, r0
    movs	r0, #64
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
