.file "_F_0805DA78.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r5, =0x00002B08
    mov	r2, r8
    mul	r2, r5
    add	r3, r2, r1
    ldrh	r7, [r3, #28]
    lsl	r0, r7, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r7, r1, #0
    mov	sl, r5
    mov	r9, r2
    add	r5, r3, #0
.L_loop:
    mov	r1, r9
    add	r0, r6, r1
    ldr	r2, =0x000028A4
    add	r1, r7, r2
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
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r4
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
