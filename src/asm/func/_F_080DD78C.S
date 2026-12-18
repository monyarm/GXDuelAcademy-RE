.file "_F_080DD78C.S"
.thumb
F_080DD78C:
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
    beq	.L_skip
    movs	r0, #192
    lsl	r0, r0, #12
    and	r1, r0
    lsr	r0, r1, #18
    b	.L_skip_2
    .ltorg
.L_skip:
    ldr	r0, =scene_card_info_spell_trap_card_frame
    b	.L_return
    .ltorg
.L_skip_2:
    ldr	r0, =scene_card_info_monster_card_frame
.L_return:
    bx	lr
    .ltorg
