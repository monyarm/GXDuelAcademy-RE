.file "_F_080601E8.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r2, r8
    mul	r2, r4
    add	r3, r2, r1
    ldrh	r5, [r3, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r5, r1, #0
    add	r7, r2, #0
    ldr	r0, =card_number_to_id
    mov	r9, r0
    add	r4, r3, #0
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
    ldr	r3, =0x00002B08
    mul	r1, r3
    add	r0, r0, r1
    add	r0, r0, r5
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #16
    add	r0, r9
    ldrh	r0, [r0, #0]
    cmp	r0, sl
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
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
