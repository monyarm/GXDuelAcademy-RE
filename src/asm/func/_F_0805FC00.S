.file "_F_0805FC00.S"
.thumb
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip
    ldr	r5, =card_number_to_id
.L_loop:
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r7, =0x000028A4
    add	r1, r4, r7
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, sl
    beq	.L_skip_2
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =0x000017C5
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrh	r0, [r0, #28]
    lsl	r0, r0, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r1, [r0, #27]
    lsr	r2, r1, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_skip_3
    bl	F_08061382
.L_skip_3:
    ldr	r5, =card_number_to_id
.L_loop_2:
    mov	r0, r8
    mul	r0, r3
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r4, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    cmp	r2, sl
    beq	.L_skip_4
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r2, #7
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r4
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r0, r5
    ldr	r1, =0x000017C5
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, #1
    ldr	r4, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r0, r0, r4
    ldrb	r7, [r0, #27]
    lsr	r2, r7, #7
    movs	r1, #63
    ldrb	r0, [r0, #28]
    and	r1, r0
    lsl	r1, r1, #1
    orr	r1, r2
    cmp	r6, r1
    blt	.L_loop_2
    bl	F_08061382
    .ltorg
