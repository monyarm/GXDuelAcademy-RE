.file "_F_080603D4.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r3, r8
    mul	r3, r2
    add	r4, r3, r1
    ldrh	r5, [r4, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip
    add	r5, r1, #0
    mov	sl, r2
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
.L_loop:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =0x0000186B
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrh	r1, [r4, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r4, =0x00002B08
    mov	r3, r8
    mul	r3, r4
    ldr	r5, =PlayerDuelData
    add	r2, r3, r5
    ldrb	r7, [r2, #27]
    lsr	r1, r7, #7
    movs	r0, #63
    ldrb	r5, [r2, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip_3
    bl	F_08061382
.L_skip_3:
    ldr	r5, =PlayerDuelData
    mov	sl, r4
    add	r7, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_loop_2:
    add	r0, r6, r7
    ldr	r2, =0x00002824
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mov	r3, sl
    mul	r3, r1
    add	r1, r3, #0
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldr	r1, =0x0000186B
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
