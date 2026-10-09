.file "_F_0805D014.S"
.thumb
    movs	r6, #0
    ldr	r3, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r2, r0, r3
    ldrb	r5, [r2, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r7, [r2, #28]
    and	r0, r7
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    mov	r9, r3
    add	r7, r4, #0
    add	r5, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x00002824
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    mov	r2, r9
    add	r1, r0, r2
    add	r0, r1, #0
    add	r0, #48
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #27
    cmp	r0, #22
    bgt	.L_skip_2
    cmp	r0, #21
    blt	.L_skip_2
    ldr	r0, =card_number_to_id
    ldrh	r1, [r1, #36]
    lsl	r1, r1, #17
    lsr	r1, r1, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x00001497
    cmp	r1, r0
    blt	.L_skip_3
    add	r0, #3
    cmp	r1, r0
    ble	.L_skip_2
    ldr	r0, =0x000017AE
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
.L_skip_3:
    movs	r1, #127
    and	r1, r4
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r1, r4, #7
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r1, r0, #17
    lsr	r1, r1, #17
    mov	r0, r8
    bl	F_0801112C
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r3, [r5, #27]
    lsr	r1, r3, #7
    movs	r0, #63
    ldrb	r4, [r5, #28]
    and	r0, r4
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
