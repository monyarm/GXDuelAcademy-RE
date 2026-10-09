.file "_F_0805E000.S"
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
    mov	r9, r1
    add	r7, r3, #0
    str	r2, [sp, #144]
.L_loop:
    mov	r0, r8
    mul	r0, r7
    add	r0, r6, r0
    ldr	r1, =0x000029A4
    add	r1, r9
    add	r0, r0, r1
    ldrb	r4, [r0, #0]
    movs	r3, #127
    and	r3, r4
    lsl	r1, r3, #2
    add	r1, r1, r3
    lsl	r1, r1, #4
    movs	r2, #128
    and	r2, r4
    lsl	r0, r2, #16
    lsr	r0, r0, #23
    mul	r0, r7
    add	r1, r1, r0
    add	r1, r9
    ldrh	r1, [r1, #36]
    lsl	r5, r1, #17
    lsl	r0, r3, #2
    add	r0, r0, r3
    lsl	r0, r0, #4
    lsl	r2, r2, #24
    lsr	r2, r2, #31
    add	r1, r2, #0
    mul	r1, r7
    add	r0, r0, r1
    add	r0, r9
    ldrh	r0, [r0, #36]
    lsl	r0, r0, #17
    lsr	r0, r0, #15
    ldr	r1, =card_stats
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, sl
    bne	.L_skip_2
    ldr	r0, =card_number_to_id
    lsr	r1, r5, #16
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
    add	r0, r4, #0
    bl	F_0800B6E8
.L_skip_2:
    add	r6, #1
    ldr	r2, [sp, #144]
    ldrh	r2, [r2, #30]
    lsl	r0, r2, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    bl	F_08061382
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
