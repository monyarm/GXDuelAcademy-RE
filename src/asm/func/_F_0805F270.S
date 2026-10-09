.file "_F_0805F270.S"
.thumb
    movs	r6, #0
    ldr	r2, =PlayerDuelData
    ldr	r7, =0x00002B08
    mov	r4, r8
    mul	r4, r7
    add	r3, r4, r2
    ldrb	r5, [r3, #27]
    lsr	r1, r5, #7
    movs	r0, #63
    ldrb	r5, [r3, #28]
    and	r0, r5
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    bge	.L_skip
    add	r5, r2, #0
    mov	sl, r7
    add	r7, r4, #0
    add	r4, r3, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_loop:
    add	r0, r6, r7
    ldr	r2, =0x00002824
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
    mov	r3, sl
    mul	r3, r0
    add	r0, r3, #0
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip_2
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    ldrb	r0, [r4, #27]
    lsr	r1, r0, #7
    movs	r0, #63
    ldrb	r2, [r4, #28]
    and	r0, r2
    lsl	r0, r0, #1
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    movs	r6, #0
    ldr	r3, =0x00002B08
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldr	r0, [r2, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    bge	.L_skip_3
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_loop_2:
    add	r0, r6, r7
    ldr	r2, =0x00002924
    add	r1, r4, r2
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip_4
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_4:
    add	r6, #1
    ldr	r0, [r5, #28]
    lsl	r0, r0, #12
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_2
.L_skip_3:
    movs	r6, #0
    ldr	r3, =0x00002B08
    mov	r1, r8
    mul	r1, r3
    ldr	r4, =PlayerDuelData
    add	r2, r1, r4
    ldrh	r5, [r2, #28]
    lsl	r0, r5, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip_5
    bl	F_08061382
.L_skip_5:
    mov	sl, r3
    add	r7, r1, #0
    add	r5, r2, #0
    ldr	r0, =0x000016F8
    mov	r9, r0
.L_loop_3:
    add	r0, r6, r7
    ldr	r2, =0x000028A4
    add	r1, r4, r2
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
    add	r1, r1, r4
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    ldr	r1, =card_number_to_id
    lsr	r0, r0, #16
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    cmp	r0, r9
    bne	.L_skip_6
    add	r0, r2, #0
    bl	RemoveCardFromEffectRegister
.L_skip_6:
    add	r6, #1
    ldrh	r1, [r5, #28]
    lsl	r0, r1, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop_3
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
