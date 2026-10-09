.file "_F_08023F06.S"
.thumb
.L_loop:
    movs	r0, #1
    bl	F_08025022
    lsl	r0, r0, #1
    lsl	r0, r0, #12
    lsl	r0, r6, #24
    lsl	r2, r0, #8
    lsl	r2, r2, #13
    .hword 0x0000
    ldr	r4, =0x000007CC
    add	r3, r7, r4
    ldrb	r2, [r3, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r3, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    bl	HandleWinCondition
    cmp	r0, #0
    beq	.L_skip
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    bl	F_08024716
.L_skip:
    ldr	r2, =0x00000544
    add	r2, r2, r6
    mov	r8, r2
    ldrb	r5, [r2, #0]
    lsl	r3, r5, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r5, #193
    lsl	r5, r5, #2
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r7, #127
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r3, r3, #25
    sub	r3, #1
    lsl	r0, r3, #1
    add	r0, r0, r3
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mov	r9, r1
    mov	r3, r9
    mul	r3, r0
    add	r0, r3, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #17
    bl	F_0806162C
    movs	r2, #250
    lsl	r2, r2, #3
    add	r1, r6, r2
    strh	r0, [r1, #0]
    lsl	r0, r0, #16
    cmp	r0, #0
    bge	.L_skip_2
    movs	r0, #1
    ldrb	r3, [r4, #0]
    and	r0, r3
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_2:
    ldr	r0, =0x000007D4
    add	r3, r6, r0
    ldr	r2, =D_097D9BEC
    movs	r0, #0
    ldrsh	r1, [r1, r0]
    lsl	r0, r1, #3
    sub	r0, r0, r1
    lsl	r0, r0, #2
    add	r2, #4
    add	r0, r0, r2
    ldr	r0, [r0, #0]
    str	r0, [r3, #0]
    cmp	r0, #0
    bne	.L_skip_3
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_3:
    mov	r2, r8
    ldrb	r2, [r2, #0]
    lsl	r3, r2, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #20
    bhi	.L_skip_4
    b	.L_skip_5
.L_skip_4:
    movs	r2, #0
    mov	sl, r2
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000305
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #4
    beq	.L_skip_6
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    movs	r1, #31
    bl	F_0800E158
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    neg	r1, r0
    orr	r1, r0
    lsr	r1, r1, #31
    mov	sl, r1
.L_skip_6:
    mov	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r3, r0, #24
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    ldr	r2, =card_number_to_id
    mov	r8, r2
    cmp	r0, #4
    bne	.L_skip_7
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r0, =PlayerDuelData
    add	r2, r2, r0
    ldr	r0, [r2, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    add	r1, r7, #0
    and	r1, r0
    cmp	r1, #5
    beq	.L_skip_7
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    add	r0, r7, #0
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r3, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r5
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mov	r1, r9
    mul	r1, r0
    add	r0, r1, #0
    add	r2, r2, r0
    ldr	r5, =PlayerDuelData
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x0000146F
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_8
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    add	r1, r1, r4
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #27
    lsr	r0, r0, #28
    cmp	r0, #6
    beq	.L_skip_7
    movs	r0, #1
    mov	sl, r0
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    movs	r1, #1
    mov	sl, r1
.L_skip_7:
    ldr	r4, =PlayerDuelData
    ldr	r6, =EffectContext
    ldr	r2, =0x00000544
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsl	r5, r3, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r6
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r4
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r8
    ldr	r1, =0x0000147E
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_9
    movs	r4, #0
    mov	sl, r4
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r5, =0x00000306
    add	r1, r1, r5
    movs	r0, #9
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_skip_9:
    mov	r3, sl
    cmp	r3, #0
    beq	.L_skip_10
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r4, =0x00000306
    add	r1, r1, r4
    movs	r0, #8
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    lsr	r0, r3, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r6
    ldr	r0, =0x00000306
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_10
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    movs	r1, #200
    bl	F_08024F40
    .ltorg
.L_skip_10:
    ldr	r2, =EffectContext
    ldr	r3, =0x00000544
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsl	r5, r0, #24
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r3, r0, #24
    movs	r1, #251
    lsl	r1, r1, #3
    add	r0, r2, r1
    movs	r1, #0
    strb	r3, [r0, #0]
    ldr	r4, =0x000007CE
    add	r0, r2, r4
    strb	r1, [r0, #0]
    lsr	r1, r5, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    ldr	r1, =0x00000306
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    add	r7, r2, #0
    cmp	r0, #0
    bge	.L_skip_11
    lsr	r0, r5, #25
    sub	r0, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    add	r1, r1, r7
    ldr	r2, =0x00000306
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #28
    cmp	r0, #0
    bge	.L_skip_11
    ldr	r4, =PlayerDuelData
    add	r2, r3, #0
    movs	r3, #127
    add	r0, r3, #0
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =0x00002B08
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r4
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r3, r0
    cmp	r3, #5
    beq	.L_skip_12
    cmp	r3, #5
    bgt	.L_skip_13
    cmp	r3, #0
    beq	.L_skip_12
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    cmp	r3, #10
    bne	.L_skip_14
.L_skip_12:
    ldr	r2, =EffectContext
    ldr	r3, =0x00000544
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r2
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    movs	r5, #251
    lsl	r5, r5, #3
    add	r2, r2, r5
    ldrb	r1, [r2, #0]
    movs	r2, #255
    bl	F_080184C0
.L_skip_14:
    ldr	r0, =EffectContext
    ldr	r1, =0x000007CC
    add	r0, r0, r1
    movs	r1, #1
    ldrb	r2, [r0, #0]
    and	r1, r2
    movs	r2, #200
    orr	r1, r2
    strb	r1, [r0, #0]
    bl	F_08025020
    .ltorg
.L_skip_11:
    ldr	r3, =0x000007C6
    add	r0, r7, r3
    movs	r1, #0
    movs	r3, #128
    strb	r3, [r0, #0]
    ldr	r4, =0x000007C7
    add	r0, r7, r4
    strb	r1, [r0, #0]
    ldr	r5, =0x000007CC
    add	r4, r7, r5
    ldrb	r2, [r4, #0]
    lsr	r1, r2, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    ldr	r6, =PlayerDuelData
    ldr	r1, =0x00000544
    add	r0, r7, r1
    ldrb	r0, [r0, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r4, #193
    lsl	r4, r4, #2
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r5, #127
    add	r0, r5, #0
    and	r0, r1
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    lsr	r2, r2, #25
    sub	r2, #1
    lsl	r0, r2, #1
    add	r0, r0, r2
    lsl	r0, r0, #3
    add	r0, r0, r7
    add	r0, r0, r4
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #24
    and	r3, r0
    lsl	r3, r3, #16
    lsr	r3, r3, #23
    ldr	r0, =0x00002B08
    mul	r0, r3
    add	r1, r1, r0
    add	r1, r1, r6
    ldr	r0, [r1, #48]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    and	r5, r0
    cmp	r5, #5
    beq	.L_skip_15
    cmp	r5, #5
    bgt	.L_skip_16
    cmp	r5, #0
    beq	.L_skip_15
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_16:
    cmp	r5, #10
    beq	.L_skip_15
    b	.L_loop
.L_skip_15:
    ldr	r2, =0x00000544
    add	r0, r7, r2
    ldrb	r0, [r0, #0]
    lsr	r1, r0, #1
    sub	r1, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r0, r7
    movs	r3, #193
    lsl	r3, r3, #2
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #23
    lsr	r1, r1, #24
    movs	r0, #1
    bl	F_08022084
    b	.L_loop
    .ltorg
    bl	HandleWinCondition
    mov	r9, r0
    cmp	r0, #0
    beq	.L_skip_17
    movs	r5, #241
    lsl	r5, r5, #3
    add	r2, r6, r5
    b	F_08024716
.L_skip_17:
    ldr	r2, =0x00000544
    add	r7, r6, r2
    ldrb	r3, [r7, #0]
    lsr	r1, r3, #1
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    movs	r4, #187
    lsl	r4, r4, #2
    add	r4, r4, r6
    mov	r8, r4
    add	r0, r8
    bl	F_080233A4
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_18
    add	r3, sp, #256
    ldrb	r0, [r7, #0]
    lsl	r2, r0, #24
    lsr	r1, r2, #25
    strh	r1, [r3, #0]
    add	r5, r0, #0
    cmp	r1, #1
    bls	.L_skip_19
    add	r0, sp, #260
    add	r4, sp, #284
    movs	r1, #1
    strh	r1, [r3, #2]
    lsl	r2, r5, #24
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
    ldrb	r7, [r7, #0]
    lsr	r0, r7, #1
    lsl	r1, r0, #1
    add	r1, r1, r0
    lsl	r1, r1, #3
    movs	r5, #181
    lsl	r5, r5, #2
    add	r0, r6, r5
    add	r1, r1, r0
    add	r0, r4, #0
    movs	r2, #24
    bl	LoadDataInWordChuncks
    b	.L_skip_20
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_19:
    add	r0, sp, #260
    mov	r1, r9
    strh	r1, [r3, #2]
    lsr	r2, r2, #25
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    add	r1, r8
    movs	r2, #24
    bl	LoadDataInWordChuncks
.L_skip_20:
    ldr	r0, =0x0000F071
    add	r1, sp, #256
    movs	r2, #52
    bl	F_08026F30
    ldr	r1, =0x02020630
    ldr	r2, =0x00000351
    add	r1, r1, r2
    movs	r0, #65
    neg	r0, r0
    ldrb	r3, [r1, #0]
    and	r0, r3
    strb	r0, [r1, #0]
    ldr	r2, =EffectContext
    ldr	r4, =0x000007CC
    add	r2, r2, r4
    ldrb	r3, [r2, #0]
    lsr	r1, r3, #1
    add	r1, #1
    lsl	r1, r1, #1
    movs	r0, #1
    and	r0, r3
    b	.L_skip_21
    .ltorg
.L_skip_18:
    ldrb	r7, [r7, #0]
    lsl	r4, r7, #24
    lsr	r0, r4, #25
    cmp	r0, #1
    bls	.L_skip_22
    ldr	r5, =0x000007D4
    add	r3, r6, r5
    add	r1, r0, #0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    add	r2, r1, #0
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #3
    movs	r4, #181
    lsl	r4, r4, #2
    add	r2, r6, r4
    add	r1, r1, r2
    ldr	r2, [r3, #0]
    bl	CallFunctionBxR2
    sub	r5, #14
    add	r1, r6, r5
    b	.L_skip_23
    .ltorg
.L_skip_22:
    ldr	r0, =0x000007D4
    add	r2, r6, r0
    lsr	r1, r4, #25
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, r8
    ldr	r2, [r2, #0]
    movs	r1, #0
    bl	CallFunctionBxR2
    ldr	r2, =0x000007C6
    add	r1, r6, r2
.L_skip_23:
    strb	r0, [r1, #0]
    ldr	r2, =EffectContext
    ldr	r3, =0x000007C6
    add	r0, r2, r3
    ldrb	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_24
    b	.L_loop
.L_skip_24:
    ldr	r1, =0x02020630
    ldr	r4, =0x00000351
    add	r1, r1, r4
    movs	r0, #64
    ldrb	r5, [r1, #0]
    orr	r0, r5
    strb	r0, [r1, #0]
    ldr	r0, =0x000007CC
    add	r2, r2, r0
    movs	r0, #1
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #20
.L_skip_21:
    orr	r0, r1
    strb	r0, [r2, #0]
    b	.L_loop
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
