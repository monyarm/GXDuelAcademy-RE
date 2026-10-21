.file "_F_0805425C.S"
.thumb
    push	{r4, r5, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r5, r0, r1
    ldr	r2, [r5, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    beq	.L_skip_5
    cmp	r0, #3
    beq	.L_skip_6
    b	.L_skip_4
.L_skip_3:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    add	r0, r4, #0
    movs	r1, #0
    bl	F_08033D7C
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r0, =str_select_monster_to_halve_its_atk
    b	.L_skip_7
    .ltorg
.L_skip:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_8
    ldr	r0, =0x00E000E0
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	F_08051680
    b	.L_skip_10
    .ltorg
.L_skip_5:
    ldr	r0, =str_select_monster_to_increase_atk
.L_skip_7:
    bl	AskQuestion
.L_skip_10:
    ldr	r2, [r5, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r5, #0]
.L_skip_9:
    movs	r0, #0
    b	.L_return
    .ltorg
.L_skip_6:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_11
.L_skip_8:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r5, #0]
    b	.L_skip_9
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_11:
    ldr	r0, [pc, #28]
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_9
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    ldrb	r0, [r4, #9]
    cmp	r0, r1
    bne	.L_skip_12
    movs	r0, #3
    bl	F_080E6D88
    b	.L_skip_9
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_12:
    add	r0, r4, #0
    bl	F_08051680
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    sub	sp, #256
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip_13
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    movs	r5, #0
    movs	r6, #1
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	F_0800E874
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	F_0800E888
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	F_0800E874
    cmp	r0, #0
    beq	.L_skip_14
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    sub	r0, r6, r0
    add	r1, r5, #0
    bl	F_08015A08
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #7
    beq	.L_skip_15
.L_skip_14:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop
    movs	r0, #1
    b	.L_skip_16
    .ltorg
.L_skip_13:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_17
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
    b	.L_skip_18
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_15:
    ldr	r1, [pc, #48]
    ldr	r0, =0x000024FA
    add	r2, r1, r0
    mov	r0, sp
    bl	ReplaceStringInTemplate2
    mov	r0, sp
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r2, r2, r1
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
    b	.L_skip_18
    .hword 0x0000
    str	r7, [sp, #568]
    lsr	r6, r0, #5
    .ltorg
.L_skip_17:
    movs	r0, #224
    lsl	r0, r0, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_18
    movs	r0, #3
    bl	F_080E6D88
.L_skip_18:
    movs	r0, #0
.L_skip_16:
    add	sp, #256
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
