.file "_F_08060AA0.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r3, =card_number_to_id
    mov	r9, r3
    add	r7, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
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
    ldr	r0, =0x000018A9
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #3
    cmp	r1, r0
    bge	.L_skip_3
    ldr	r0, =0x000012E5
    cmp	r1, r0
    beq	.L_skip_4
    add	r0, #30
    cmp	r1, r0
    beq	.L_skip_4
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x000018F9
    cmp	r1, r0
    beq	.L_skip_3
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #48
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_5
    b	.L_skip_3
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001943
    cmp	r1, r0
    bne	.L_skip_5
.L_skip_3:
    movs	r0, #1
    mov	r3, sl
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
    b	.L_skip_5
    .ltorg
.L_skip_4:
    movs	r0, #2
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_5:
    add	r6, #1
    ldr	r0, [r7, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
