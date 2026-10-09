.file "_F_0805D6E8.S"
.thumb
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r3, r0, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip
    add	r0, r2, #0
    mov	sl, r0
    mov	r9, r4
    add	r7, r3, #0
.L_loop:
    mov	r1, r9
    mov	r0, r8
    mul	r0, r1
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, sl
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r2, r9
    mul	r2, r0
    add	r0, r2, #0
    add	r1, r1, r0
    mov	r3, sl
    add	r4, r1, r3
    ldrh	r0, [r4, #36]
    lsl	r2, r0, #17
    lsr	r0, r2, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_2
    lsr	r0, r2, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_2
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r2, =card_number_to_id
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001526
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_4
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001694
    cmp	r1, r0
    beq	.L_skip_2
.L_skip_4:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r3, [r7, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r7, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r2, =0x00002B08
    mov	r1, r8
    mul	r1, r2
    ldr	r5, =PlayerDuelData
    add	r0, r1, r5
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_5
    mov	r9, r5
    add	r7, r2, #0
    add	r1, r1, r5
    mov	sl, r1
.L_loop_2:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x000028A4
    add	r1, r9
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    mov	r0, r9
    add	r4, r1, r0
    ldrh	r1, [r4, #36]
    lsl	r2, r1, #17
    lsr	r0, r2, #15
    ldr	r3, =card_stats
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_6
    lsr	r0, r2, #17
    bl	F_080DD328
    cmp	r0, #0
    bne	.L_skip_6
    ldrh	r4, [r4, #36]
    lsl	r0, r4, #17
    lsr	r0, r0, #16
    ldr	r4, =card_number_to_id
    add	r0, r0, r4
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001526
    cmp	r1, r0
    beq	.L_skip_6
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #32
    cmp	r1, r0
    bgt	.L_skip_8
    sub	r0, #9
    cmp	r1, r0
    blt	.L_skip_8
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r0, =0x00001694
    cmp	r1, r0
    beq	.L_skip_6
.L_skip_8:
    add	r0, r5, #0
    bl	RemoveCardFromEffectRegister
.L_skip_6:
    add	r6, #1
    mov	r5, sl
    ldrh	r5, [r5, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_5:
    movs	r6, #0
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    ldr	r7, =PlayerDuelData
    add	r1, r0, r7
    ldrh	r3, [r1, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_9
    bl	F_08061382
.L_skip_9:
    add	r5, r7, #0
    add	r4, r2, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r1, #0
.L_loop_3:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000015FA
    cmp	r1, r0
    bgt	.L_skip_10
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_11
    sub	r0, #72
    cmp	r1, r0
    beq	.L_skip_11
    cmp	r1, r0
    bgt	.L_skip_12
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_skip_13
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_13
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x000015B4
    b	.L_skip_14
    .ltorg
.L_skip_10:
    ldr	r0, =0x000018C9
    cmp	r1, r0
    bgt	.L_skip_15
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_11
    ldr	r0, =0x000015FC
    b	.L_skip_14
    .ltorg
.L_skip_15:
    ldr	r0, =0x00001943
.L_skip_14:
    cmp	r1, r0
    beq	.L_skip_11
.L_skip_13:
    add	r0, r2, #0
    bl	F_0800B6E8
.L_skip_11:
    add	r6, #1
    ldrh	r3, [r7, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
    bl	F_08061382
    .ltorg
