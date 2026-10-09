.file "_F_0805B7D8.S"
.thumb
    movs	r2, #0
    str	r2, [sp, #132]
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
    bl	F_08061382
.L_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    mov	r9, r2
.L_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000028A4
    add	r1, r7, r2
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r0, #127
    and	r0, r4
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r4
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r3, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r3, #15
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    lsl	r0, r2, #14
    lsr	r0, r0, #23
    lsl	r1, r0, #2
    add	r1, r1, r0
    ldr	r0, =0x000002EE
    cmp	r1, r0
    bgt	.L_skip_2
    movs	r0, #248
    lsl	r0, r0, #17
    and	r2, r0
    lsr	r0, r2, #20
    cmp	r0, #20
    bhi	.L_skip_2
    ldr	r1, =card_number_to_id
    lsr	r0, r3, #16
    add	r0, r0, r1
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000018B4
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_3
    ldr	r0, =0x00001654
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_4
    ldr	r0, =0x000014FC
    b	.L_skip_5
    .ltorg
.L_skip_4:
    ldr	r0, =0x000016CA
    b	.L_skip_5
    .ltorg
.L_skip_3:
    ldr	r0, =0x000018FB
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_6
    sub	r0, #54
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =0x0000191B
.L_skip_5:
    cmp	r1, r0
    beq	.L_skip_2
    add	r0, r4, #0
    bl	RemoveCardFromEffectRegister
.L_skip_2:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #28]
    lsl	r0, r3, #19
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
