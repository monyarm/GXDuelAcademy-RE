.file "_F_0805E794.S"
.thumb
    movs	r6, #0
    ldr	r1, =PlayerDuelData
    ldr	r3, =0x00002B08
    mov	r0, r8
    mul	r0, r3
    add	r2, r0, r1
    ldrh	r4, [r2, #30]
    lsl	r0, r4, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_skip
    bl	F_08061382
.L_skip:
    add	r5, r1, #0
    add	r4, r3, #0
    add	r7, r2, #0
.L_loop:
    mov	r0, r8
    mul	r0, r4
    add	r0, r6, r0
    ldr	r2, =0x000029A4
    add	r1, r5, r2
    add	r0, r0, r1
    ldrb	r3, [r0, #0]
    movs	r0, #127
    and	r0, r3
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r3
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    mul	r0, r4
    add	r1, r1, r0
    add	r1, r1, r5
    ldrh	r1, [r1, #36]
    lsl	r2, r1, #17
    ldr	r1, =card_stats
    lsr	r0, r2, #15
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #6
    bhi	.L_skip_2
    ldr	r0, =card_number_to_id
    lsr	r1, r2, #16
    add	r1, r1, r0
    ldrh	r1, [r1, #0]
    ldr	r0, =0x000015FA
    cmp	r1, r0
    bgt	.L_skip_3
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    sub	r0, #72
    cmp	r1, r0
    beq	.L_skip_2
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #51
    cmp	r1, r0
    bgt	.L_skip_5
    sub	r0, #1
    cmp	r1, r0
    blt	.L_skip_5
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x000015B4
    b	.L_skip_6
    .ltorg
.L_skip_3:
    ldr	r0, =0x000018C9
    cmp	r1, r0
    bgt	.L_skip_7
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_2
    ldr	r0, =0x000015FC
    b	.L_skip_6
    .ltorg
.L_skip_7:
    ldr	r0, =0x00001943
.L_skip_6:
    cmp	r1, r0
    beq	.L_skip_2
.L_skip_5:
    add	r0, r3, #0
    bl	F_0800B6E8
.L_skip_2:
    add	r6, #1
    ldrh	r3, [r7, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .ltorg
