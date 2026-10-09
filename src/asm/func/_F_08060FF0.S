.file "_F_08060FF0.S"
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
    b	F_08061382
.L_skip:
    add	r7, r1, #0
    add	r5, r3, #0
    ldr	r0, =card_number_to_id
    mov	sl, r0
    mov	r9, r2
.L_loop:
    mov	r0, r8
    mul	r0, r5
    add	r0, r6, r0
    ldr	r2, =0x000029A4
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
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    mul	r0, r5
    add	r1, r1, r0
    add	r1, r1, r7
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, sl
    ldrh	r1, [r0, #0]
    ldr	r0, =0x000018C9
    cmp	r1, r0
    bgt	.L_skip_2
    sub	r0, #1
    cmp	r1, r0
    bge	.L_skip_3
    sub	r0, #31
    cmp	r1, r0
    bgt	.L_skip_4
    sub	r0, #3
    cmp	r1, r0
    blt	.L_skip_4
    b	.L_skip_3
    .ltorg
.L_skip_2:
    ldr	r0, =0x000018F9
    cmp	r1, r0
    beq	.L_skip_3
    add	r0, #74
    cmp	r1, r0
    bne	.L_skip_4
.L_skip_3:
    mov	r0, r8
    add	r1, r4, #0
    mov	r2, sp
    bl	BuildTargetListCondition
    cmp	r0, #0
    beq	.L_skip_4
    add	r0, r4, #0
    bl	F_0800B6E8
.L_skip_4:
    add	r6, #1
    mov	r3, r9
    ldrh	r3, [r3, #30]
    lsl	r0, r3, #21
    lsr	r0, r0, #25
    cmp	r6, r0
    blt	.L_loop
    b	F_08061382
    .ltorg
