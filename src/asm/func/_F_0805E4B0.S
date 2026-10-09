.file "_F_0805E4B0.S"
.thumb
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r5, =0x00002B08
    mov	r0, r8
    mul	r0, r5
    add	r3, r0, r2
    ldrb	r7, [r3, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r7, [r3, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip
    add	r0, r2, #0
    mov	r9, r0
    add	r7, r5, #0
    ldr	r1, =card_number_to_id
    mov	sl, r1
    add	r5, r3, #0
.L_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, r9
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001377
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x00000FC9
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x0000142D
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip_6
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r0, =0x00001610
    cmp	r4, r0
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001611
    cmp	r4, r0
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r2, [r5, #27]
    lsr	r1, r2, #7
    movs	r0, #63
    ldrb	r3, [r5, #28]
    and	r0, r3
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
    bge	.L_skip_7
    add	r7, r5, #0
    add	r5, r2, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    add	r2, r7, #0
    add	r1, r1, r2
    mov	r9, r1
.L_loop_2:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r3, =0x000028A4
    add	r1, r7, r3
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_8
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_8
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001377
    cmp	r1, r0
    beq	.L_skip_9
    cmp	r1, r0
    bgt	.L_skip_10
    ldr	r0, =0x00000FC9
    b	.L_skip_11
    .ltorg
.L_skip_10:
    ldr	r0, =0x0000142D
.L_skip_11:
    cmp	r1, r0
    beq	.L_skip_12
    b	.L_skip_8
    .ltorg
.L_skip_9:
    ldr	r0, =0x00001610
    cmp	r4, r0
    bne	.L_skip_8
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_skip_8
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x00001611
    cmp	r4, r0
    bne	.L_skip_8
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_8:
    add	r6, #1
    mov	r1, r9
    ldrh	r1, [r1, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_7:
    movs	r6, #0
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    ldr	r3, =PlayerDuelData
    add	r1, r0, r3
    ldr	r0, [r1, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_13
    bl	F_08061382
.L_skip_13:
    add	r7, r3, #0
    add	r5, r2, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    mov	r9, r1
.L_loop_3:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, #255
    beq	.L_skip_14
    movs	r1, #127
    and	r1, r2
    add	r0, r1, #0
    sub	r0, #100
    cmp	r0, #26
    bls	.L_skip_14
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r5
    add	r0, r0, r1
    add	r0, r0, r7
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00001377
    cmp	r1, r0
    beq	.L_skip_15
    cmp	r1, r0
    bgt	.L_skip_16
    ldr	r0, =0x00000FC9
    b	.L_skip_17
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    ldr	r0, =0x0000142D
.L_skip_17:
    cmp	r1, r0
    beq	.L_skip_18
    b	.L_skip_14
    .ltorg
.L_skip_15:
    ldr	r0, =0x00001610
    cmp	r4, r0
    bne	.L_skip_14
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_18:
    ldr	r0, =0x00001611
    cmp	r4, r0
    bne	.L_skip_14
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_14:
    add	r6, #1
    mov	r3, r9
    ldr	r0, [r3, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
