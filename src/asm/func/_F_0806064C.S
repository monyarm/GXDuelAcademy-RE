.file "_F_0806064C.S"
.thumb
    movs	r6, #0
    ldr	r5, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    ldr	r7, =card_number_to_id
.L_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r2, [r0, #0]
    add	r3, r2, #0
    cmp	r2, sl
    beq	.L_skip_2
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r2, r0
    lsl	r0, r2, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =0x00000FBE
    cmp	r1, r0
    beq	.L_skip_3
    ldr	r0, =0x000018C5
    cmp	r1, r0
    bne	.L_skip_2
.L_skip_3:
    add	r0, r3, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldr	r5, =PlayerDuelData
    ldr	r4, =0x00002B08
    mov	r0, r8
    mul	r0, r4
    add	r0, r0, r5
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
