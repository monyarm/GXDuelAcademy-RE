.file "_F_080546C4.S"
.thumb
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r7, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r1, r1, r0
    mov	r8, r1
    ldr	r0, [r1, #0]
    lsl	r0, r0, #14
    lsr	r4, r0, #24
    cmp	r4, #1
    beq	.L_skip
    cmp	r4, #1
    bgt	.L_skip_2
    cmp	r4, #0
    beq	.L_skip_3
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    cmp	r4, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    cmp	r4, #3
    bne	.L_skip_7
    b	.L_skip_8
.L_skip_7:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =str_select_monster_card_zone_location_to_ren
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r2, [r7, #8]
    and	r0, r2
    strb	r0, [r7, #8]
.L_loop:
    mov	r6, r8
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_skip:
    .hword 0xF7B4
    .hword 0xFC60, 0x2800   @ vcmla.f16	d18, d0, d0, #0
    bne	.L_skip_9
    b	.L_skip_4
.L_skip_9:
    ldr	r3, =PlayerDuelData
    ldr	r1, =0x00005666
    add	r0, r3, r1
    ldrh	r2, [r0, #0]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r5, r0, #31
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    lsr	r6, r2, #8
    movs	r2, #127
    mov	sl, r2
    and	r6, r2
    cmp	r0, #0
    beq	.L_skip_10
    b	.L_skip_11
.L_skip_10:
    movs	r0, #11
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00005610
    add	r1, r3, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    mov	r9, r0
    cmp	r0, #255
    beq	.L_skip_12
    b	.L_skip_11
.L_skip_12:
    ldr	r0, =0x00002B08
    mul	r0, r5
    add	r0, r0, r3
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r6
    and	r0, r4
    cmp	r0, #0
    beq	.L_skip_13
    b	.L_skip_11
.L_skip_13:
    movs	r0, #1
    bl	F_080E6D88
    and	r5, r4
    lsl	r5, r5, #7
    add	r1, r6, #0
    mov	r2, sl
    and	r1, r2
    orr	r1, r5
    add	r0, r7, #0
    bl	F_08051650
    ldrb	r7, [r7, #0]
    and	r4, r7
    movs	r2, #7
    cmp	r4, #0
    beq	.L_skip_14
    ldr	r2, =0x00008007
.L_skip_14:
    lsl	r1, r5, #24
    lsr	r1, r1, #24
    lsl	r0, r6, #8
    orr	r1, r0
    add	r0, r2, #0
    bl	F_08022084
    mov	r6, r8
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    add	r0, #1
    mov	r1, r9
    and	r0, r1
    lsl	r0, r0, #10
    ldr	r1, =0xFFFC03FF
    and	r1, r2
    orr	r1, r0
    str	r1, [r6, #0]
    b	.L_skip_4
    .ltorg
.L_skip_6:
    ldr	r0, [pc, #4]
    bl	AskQuestion
    b	.L_loop
    ldr	r7, [sp, #584]
    lsr	r6, r0, #5
.L_skip_8:
    bl	F_08008FF8
    cmp	r0, #0
    beq	.L_skip_4
    ldr	r4, =PlayerDuelData
    ldr	r1, =0x00005666
    add	r0, r4, r1
    ldrh	r2, [r0, #0]
    movs	r1, #128
    add	r0, r2, #0
    and	r0, r1
    lsl	r0, r0, #24
    lsr	r3, r0, #31
    movs	r1, #127
    add	r0, r2, #0
    and	r0, r1
    lsr	r5, r2, #8
    movs	r2, #127
    and	r5, r2
    cmp	r0, #0
    bne	.L_skip_11
    movs	r0, #11
    mul	r0, r3
    add	r0, r5, r0
    ldr	r6, =0x00005610
    add	r1, r4, r6
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    cmp	r0, #255
    bne	.L_skip_11
    ldr	r0, =0x00002B08
    mul	r0, r3
    add	r0, r0, r4
    ldr	r1, =0x00002AEA
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    asr	r0, r5
    movs	r6, #1
    and	r0, r6
    cmp	r0, #0
    bne	.L_skip_11
    and	r3, r6
    lsl	r3, r3, #7
    mov	r8, r3
    add	r4, r5, #0
    and	r4, r2
    orr	r4, r3
    ldrb	r2, [r7, #9]
    cmp	r2, r4
    beq	.L_skip_11
    movs	r0, #1
    bl	F_080E6D88
    add	r0, r7, #0
    add	r1, r4, #0
    bl	F_08051650
    add	r0, r6, #0
    ldrb	r7, [r7, #0]
    and	r0, r7
    movs	r2, #7
    cmp	r0, #0
    beq	.L_skip_15
    ldr	r2, =0x00008007
.L_skip_15:
    mov	r6, r8
    lsl	r1, r6, #24
    lsr	r1, r1, #24
    lsl	r0, r5, #8
    orr	r1, r0
    add	r0, r2, #0
    bl	F_08022084
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_11:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_4:
    movs	r0, #0
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000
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
    beq	.L_skip_16
    cmp	r0, #1
    bgt	.L_skip_17
    cmp	r0, #0
    beq	.L_skip_18
    b	.L_skip_19
    .ltorg
.L_skip_17:
    cmp	r0, #2
    beq	.L_skip_20
    cmp	r0, #3
    beq	.L_skip_21
    b	.L_skip_19
.L_skip_18:
    ldr	r0, =str_select_your_monster_to_offer
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
.L_loop_2:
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
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_22
.L_loop_3:
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r5, #0]
    b	.L_skip_19
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_22:
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    add	r0, r4, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_loop_2
    b	.L_skip_19
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_20:
    ldr	r0, =str_select_another_monster_to_offer
    bl	AskQuestion
    b	.L_loop_2
    .ltorg
.L_skip_21:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_loop_3
    movs	r0, #240
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_19
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r1, [r0, #0]
    ldrb	r0, [r4, #9]
    cmp	r1, r0
    beq	.L_skip_23
    add	r0, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_23
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_23:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_19:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r6, r0, r1
    ldr	r2, [r6, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #1
    beq	.L_skip_24
    cmp	r0, #1
    bgt	.L_skip_25
    cmp	r0, #0
    beq	.L_skip_26
    b	.L_skip_27
    .ltorg
.L_skip_25:
    cmp	r0, #2
    beq	.L_skip_28
    b	.L_skip_27
.L_skip_26:
    ldr	r0, =str_select_monster_to_equip
    bl	AskQuestion
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #8]
    and	r0, r1
    strb	r0, [r4, #8]
    b	.L_skip_29
    .ltorg
.L_skip_24:
    ldr	r1, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_30
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r6, #0]
.L_loop_4:
    movs	r0, #0
    b	.L_return_3
    .ltorg
.L_skip_30:
    ldr	r0, [pc, #64]
    bl	F_08009094
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_080296D0
    cmp	r0, #0
    beq	.L_skip_31
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_loop_4
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop_4
    .hword 0x0000
    lsl	r0, r4, #3
    lsl	r0, r4, #3
    .ltorg
.L_skip_31:
    movs	r0, #3
    bl	F_080E6D88
    b	.L_loop_4
.L_skip_28:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #31
    lsr	r0, r0, #31
    ldrb	r2, [r4, #9]
    ldr	r5, =PlayerDuelData
    movs	r1, #127
    and	r1, r2
    lsl	r3, r1, #2
    add	r3, r3, r1
    lsl	r3, r3, #4
    movs	r1, #128
    and	r1, r2
    lsl	r1, r1, #24
    lsr	r1, r1, #31
    ldr	r4, =0x00002B08
    mul	r1, r4
    add	r3, r3, r1
    add	r3, r3, r5
    add	r3, #48
    ldrb	r3, [r3, #0]
    lsr	r3, r3, #5
    movs	r1, #12
    bl	F_08026970
.L_skip_29:
    ldr	r2, [r6, #0]
    lsl	r1, r2, #14
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #10
    ldr	r0, =0xFFFC03FF
    and	r0, r2
    orr	r0, r1
    str	r0, [r6, #0]
    b	.L_loop_4
    .ltorg
.L_skip_27:
    ldr	r0, [pc, #20]
    ldr	r1, =0x00005656
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    add	r0, r4, #0
    bl	F_08051650
    movs	r0, #1
.L_return_3:
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000
    movs	r2, #80
    lsl	r2, r0, #8
    .ltorg
