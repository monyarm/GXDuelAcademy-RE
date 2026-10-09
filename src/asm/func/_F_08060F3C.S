.file "_F_08060F3C.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    b	F_08061382
.L_skip:
    ldr	r7, =card_number_to_id
    add	r5, r1, #0
.L_loop:
    mov	r0, r8
    mul	r0, r2
    add	r0, r6, r0
    ldr	r2, =0x00002924
    add	r1, r1, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    add	r0, r4, #0
    movs	r1, #4
    bl	F_0800E158
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_skip_2
    movs	r0, #1
    mov	r3, sl
    and	r0, r3
    cmp	r0, #0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    movs	r0, #127
    and	r0, r4
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =0x00002B08
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r5
    ldrh	r2, [r2, #36]
    lsl	r0, r2, #17
    lsr	r0, r0, #16
    add	r0, r0, r7
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000012E5
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #30
    cmp	r1, r0
    bne	.L_skip_4
.L_skip_3:
    movs	r0, #2
    mov	r1, sl
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, #1
    ldr	r1, =PlayerDuelData
    ldr	r2, =0x00002B08
    mov	r0, r8
    mul	r0, r2
    add	r0, r0, r1
    ldr	r0, [r0, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    b	F_08061382
    .ltorg
