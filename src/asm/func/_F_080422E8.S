.file "_F_080422E8.S"
.thumb
    push	{r4, r5, lr}
    sub	sp, #128
    add	r4, r0, #0
    ldr	r0, =EffectContext
    ldr	r1, =0x000007C6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #126
    beq	.L_skip
    cmp	r0, #126
    bgt	.L_skip_2
    cmp	r0, #125
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #127
    beq	.L_skip_5
    cmp	r0, #128
    bne	.L_skip_4
    ldrb	r4, [r4, #0]
    lsl	r4, r4, #31
    lsr	r4, r4, #31
    ldr	r0, =0x000013EA
    bl	F_080DD72C
    add	r1, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_4
    movs	r5, #0
.L_loop_2:
    movs	r4, #0
.L_loop:
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_6
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_0800E888
    cmp	r0, #0
    bne	.L_skip_7
.L_skip_6:
    add	r4, #1
    cmp	r4, #4
    ble	.L_loop
    add	r5, #1
    cmp	r5, #1
    ble	.L_loop_2
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldr	r4, =str_select_monster_to_equip_5_s_7
    ldr	r0, =0x000013EA
    bl	F_080DD72C
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bl	GetCardNameFromOrdId
    add	r2, r0, #0
    mov	r0, sp
    add	r1, r4, #0
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
.L_loop_3:
    movs	r0, #126
    b	.L_skip_8
    .ltorg
.L_skip:
    ldr	r0, =0x00E000E0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_3
    ldrb	r4, [r4, #0]
    lsl	r0, r4, #31
    lsr	r0, r0, #31
    bl	F_08011120
    movs	r0, #125
    b	.L_skip_8
    .ltorg
.L_skip_3:
    movs	r0, #1
    ldrb	r4, [r4, #0]
    and	r0, r4
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r1, =0x00008024
.L_skip_9:
    add	r0, r1, #0
    bl	F_080220D4
    movs	r0, #124
    b	.L_skip_8
    .ltorg
.L_skip_7:
    movs	r0, #127
    b	.L_skip_8
.L_skip_4:
    movs	r0, #0
.L_skip_8:
    add	sp, #128
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{lr}
    add	r1, r0, #0
    movs	r0, #8
    ldrb	r2, [r1, #2]
    and	r0, r2
    cmp	r0, #0
    bne	.L_skip_10
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    movs	r1, #36
    cmp	r0, #0
    beq	.L_skip_11
    ldr	r1, =0x00008024
.L_skip_11:
    add	r0, r1, #0
    bl	F_080220D4
.L_skip_10:
    movs	r0, #0
    pop	{r1}
    bx	r1
    .ltorg
    movs	r0, #0
    bx	lr
