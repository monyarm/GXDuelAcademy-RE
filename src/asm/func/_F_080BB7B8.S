.file "_F_080BB7B8.S"
.thumb
F_080BB7B8:
    ldr	r1, =BaseMemoryAddr
    lsl	r0, r0, #3
    add	r0, r0, r1
    ldr	r1, =0x00004F08
    add	r0, r0, r1
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #28
    lsr	r0, r0, #28
    cmp	r0, #9
    bhi	.L_skip
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
    .word .L_case_8
    .word .L_case_9
    .word .L_case_10
.L_case:
    ldr	r0, =text_113
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =text_114
    b	.L_return
    .ltorg
.L_case_3:
    ldr	r0, =text_115
    b	.L_return
    .ltorg
.L_case_4:
    ldr	r0, =text_116
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =text_118
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =text_119
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =text_120
    b	.L_return
    .ltorg
.L_case_8:
    ldr	r0, =text_121
    b	.L_return
    .ltorg
.L_case_9:
    ldr	r0, =text_122
    b	.L_return
    .ltorg
.L_case_10:
    ldr	r0, =text_123
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
