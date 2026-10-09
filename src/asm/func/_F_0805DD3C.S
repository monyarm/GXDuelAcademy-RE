.file "_F_0805DD3C.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #28]
    lsl	r0, r4, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061486
.L_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    ldr	r7, =card_number_to_id
    mov	r9, r7
    add	r7, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000028A4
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
    ldr	r0, =0x000012A5
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x00001123
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    blt	.L_skip_4
    ldr	r0, =0x0000127F
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #2
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x0000154A
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_6
    ldr	r0, =0x000012BE
    cmp	r1, r0
    beq	.L_skip_2
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x00001566
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #5
.L_skip_5:
    cmp	r1, r0
    blt	.L_skip_4
.L_skip_2:
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, #1
    ldrh	r3, [r7, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061486
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
