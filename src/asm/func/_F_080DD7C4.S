.file "_F_080DD7C4.S"
.thumb
F_080DD7C4:
    lsl	r0, r0, #16
    ldr	r1, =card_stats
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r1
    lsr	r0, r0, #20
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    beq	.L_skip_2
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    cmp	r0, #2
    beq	.L_skip_3
    cmp	r0, #2
    bgt	.L_skip_4
    b	.L_skip_5
    .ltorg
.L_skip:
    ldr	r0, =card_frame_palettes_spell
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =card_frame_palettes_trap
    b	.L_return
    .ltorg
.L_skip_5:
    cmp	r0, #1
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_4:
    cmp	r0, #3
    beq	.L_skip_8
    b	.L_skip_7
.L_skip_6:
    ldr	r0, =card_frame_palettes_effect
    b	.L_return
    .ltorg
.L_skip_3:
    ldr	r0, =card_frame_palettes_fusion
    b	.L_return
    .ltorg
.L_skip_8:
    ldr	r0, =card_frame_palettes_ritual
    b	.L_return
    .ltorg
.L_skip_7:
    ldr	r0, =card_frame_palettes_normal
.L_return:
    bx	lr
    .ltorg
