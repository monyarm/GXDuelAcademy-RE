.file "_F_080ABADC.S"
.thumb
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    sub	r0, r1, #1
    cmp	r0, #5
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
.L_case:
    ldr	r0, =card_stats
    lsl	r1, r2, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    lsr	r0, r0, #29
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #248
    lsl	r1, r1, #17
    and	r0, r1
    lsr	r0, r0, #20
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_3:
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #224
    lsl	r1, r1, #12
    and	r0, r1
    lsr	r0, r0, #17
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_4:
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_5:
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    lsl	r1, r1, #14
    lsr	r1, r1, #23
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_case_6:
    ldr	r1, =card_stats
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldr	r0, =0x000001FF
    and	r1, r0
.L_skip_2:
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #1
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #1
    neg	r0, r0
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary
