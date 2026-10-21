.file "_F_08055FE8.S"
.thumb
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r4, r0, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    bne	.L_skip
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r5, #8]
    and	r0, r1
    strb	r0, [r5, #8]
    ldr	r0, =str_select_card_on_the_field_to_destroy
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
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, [pc, #48]
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_3
    add	r0, r5, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_3
    movs	r0, #1
    bl	F_080E6D88
    movs	r0, #1
    b	.L_return
    lsl	r6, r7, #3
    lsl	r6, r7, #3
    .ltorg
.L_skip_3:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_2:
    movs	r0, #0
.L_return:
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000
    push	{r4, r5, r6, r7, lr}
    add	r6, r0, #0
    ldr	r0, =EffectContext
    movs	r1, #248
    lsl	r1, r1, #3
    add	r3, r0, r1
    ldr	r2, [r3, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r6, #8]
    and	r0, r1
    strb	r0, [r6, #8]
    movs	r0, #1
    ldrb	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip_6
    b	.L_skip_7
.L_skip_6:
    ldr	r3, =card_number_to_id
    ldr	r4, =PlayerDuelData
    ldrh	r0, [r6, #0]
    lsl	r2, r0, #23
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r3
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015F9
    cmp	r1, r0
    beq	.L_skip_8
    cmp	r1, r0
    bgt	.L_skip_9
    sub	r0, #72
    cmp	r1, r0
    beq	.L_skip_8
    add	r0, #3
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x000015FA
    cmp	r1, r0
    beq	.L_skip_11
    ldr	r0, =0x0000174C
.L_skip_10:
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r5, #5
    ldr	r7, =TargetSelect
.L_loop:
    add	r0, r5, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_14
    movs	r0, #127
    and	r0, r4
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_14
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_14
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_13
.L_skip_14:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop
.L_skip_13:
    movs	r0, #1
    b	.L_return_2
    .ltorg
.L_skip_12:
    movs	r5, #0
    ldr	r7, =TargetSelect
.L_loop_2:
    add	r0, r5, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_15
    movs	r0, #127
    and	r0, r4
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_15
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_15
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_13
.L_skip_15:
    add	r5, #1
    cmp	r5, #10
    ble	.L_loop_2
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    movs	r5, #0
    ldr	r1, =0x00005610
    add	r7, r4, r1
.L_loop_3:
    add	r0, r5, r7
    ldrb	r4, [r0, #0]
    cmp	r4, #255
    beq	.L_skip_16
    movs	r0, #127
    and	r0, r4
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_16
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_16
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    bne	.L_skip_13
.L_skip_16:
    add	r5, #1
    cmp	r5, #4
    ble	.L_loop_3
    b	.L_skip_13
    .ltorg
.L_skip_7:
    ldr	r4, =card_number_to_id
    ldr	r3, =PlayerDuelData
    ldrh	r6, [r6, #0]
    lsl	r2, r6, #23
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015F9
    cmp	r1, r0
    beq	.L_skip_17
    cmp	r1, r0
    bgt	.L_skip_18
    sub	r0, #72
    cmp	r1, r0
    beq	.L_skip_17
    add	r0, #3
    b	.L_skip_19
    .ltorg
.L_skip_18:
    ldr	r0, =0x000015FA
    cmp	r1, r0
    beq	.L_skip_20
    ldr	r0, =0x0000174C
.L_skip_19:
    cmp	r1, r0
    beq	.L_skip_21
    b	.L_skip_13
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_17:
    ldr	r0, =str_select_opponent_s_spell_trap_card_to_des
    b	.L_skip_22
    .ltorg
.L_skip_21:
    ldr	r0, =str_select_opponent_s_card_to_destroy
    b	.L_skip_22
    .ltorg
.L_skip_20:
    ldr	r0, =str_select_monster_to_destroy
.L_skip_22:
    bl	AskQuestion
    ldr	r2, =EffectContext
    movs	r0, #248
    lsl	r0, r0, #3
    add	r2, r2, r0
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
    b	.L_skip_23
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r1, [pc, #24]
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r1, r0
    movs	r0, #2
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_24
    ldr	r0, =0xFFFC03FF
    and	r2, r0
    str	r2, [r3, #0]
    b	.L_skip_23
    .hword 0x0000
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    .ltorg
.L_skip_24:
    ldr	r4, [pc, #64]
    ldr	r3, =PlayerDuelData
    ldrh	r1, [r6, #0]
    lsl	r2, r1, #23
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
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015F9
    cmp	r1, r0
    beq	.L_skip_25
    cmp	r1, r0
    bgt	.L_skip_26
    sub	r0, #72
    cmp	r1, r0
    beq	.L_skip_27
    add	r0, #3
    b	.L_skip_28
    strh	r4, [r4, #48]
    lsr	r2, r7, #1
    .ltorg
.L_skip_26:
    ldr	r0, =0x000015FA
    cmp	r1, r0
    beq	.L_skip_29
    ldr	r0, =0x0000174C
.L_skip_28:
    cmp	r1, r0
    beq	.L_skip_30
    b	.L_skip_31
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_27:
    movs	r5, #12
    b	.L_skip_31
.L_skip_30:
    movs	r5, #254
    b	.L_skip_31
.L_skip_25:
    movs	r5, #2
    b	.L_skip_31
.L_skip_29:
    movs	r5, #208
.L_skip_31:
    lsl	r0, r5, #16
    bl	F_08009094
    cmp	r0, #0
    beq	.L_skip_23
    ldr	r0, =PlayerDuelData
    ldr	r1, =0x00005668
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_080616B8
    cmp	r0, #0
    beq	.L_skip_32
    add	r0, r6, #0
    add	r1, r4, #0
    bl	F_08051680
    cmp	r0, #0
    beq	.L_skip_32
    b	.L_skip_13
.L_skip_32:
    movs	r0, #3
    bl	F_080E6D88
.L_skip_23:
    movs	r0, #0
.L_return_2:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
