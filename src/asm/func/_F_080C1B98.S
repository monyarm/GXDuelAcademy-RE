.file "_F_080C1B98.S"
.thumb
F_080C1B98:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r2, #0
    beq	.L_skip
    cmp	r2, #1
    beq	.L_skip_2
    ldr	r0, =pda_mails
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r0, #8
    b	.L_skip_3
    .ltorg
.L_skip:
    cmp	r1, #8
    bcs	.L_skip_4
    ldr	r0, =char_duel_accept_table
    b	.L_skip_5
    .ltorg
.L_skip_2:
    cmp	r1, #8
    bcs	.L_skip_4
    ldr	r0, =char_duel_decline_table
.L_skip_5:
    lsl	r1, r1, #2
.L_skip_3:
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    movs	r0, #0
.L_return:
    bx	lr
