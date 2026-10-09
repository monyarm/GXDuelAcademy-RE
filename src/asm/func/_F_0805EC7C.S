.file "_F_0805EC7C.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r3, r0, r1
    ldrh	r4, [r3, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip
    add	r5, r1, #0
    add	r4, r2, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r3, #0
.L_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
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
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_2
    ldr	r0, =0x0000142D
    cmp	r1, r0
    bne	.L_skip_3
.L_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_3:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    ldr	r4, =PlayerDuelData
    add	r2, r0, r4
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip_4
    bl	F_08061382
.L_skip_4:
    add	r7, r4, #0
    add	r5, r3, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r2, #0
.L_loop_2:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x00002824
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    add	r2, r0, #0
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00000FC9
    cmp	r1, r0
    beq	.L_skip_5
    ldr	r0, =0x0000142D
    cmp	r1, r0
    bne	.L_skip_6
.L_skip_5:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_6:
    add	r6, #1
    ldrb	r3, [r4, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop_2
    bl	F_08061382
    .ltorg
