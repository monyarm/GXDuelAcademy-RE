.file "_F_080BB7B8.S"
.thumb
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
    ldr	r0, =0x093F8400
    b	.L_return
    .ltorg
.L_case_2:
    ldr	r0, =0x093F8402
    b	.L_return
    .ltorg
.L_case_3:
    ldr	r0, =0x093F8404
    b	.L_return
    .ltorg
.L_case_4:
    ldr	r0, =0x093F8406
    b	.L_return
    .ltorg
.L_case_5:
    ldr	r0, =0x093F841C
    b	.L_return
    .ltorg
.L_case_6:
    ldr	r0, =0x093F8422
    b	.L_return
    .ltorg
.L_case_7:
    ldr	r0, =0x093F842A
    b	.L_return
    .ltorg
.L_case_8:
    ldr	r0, =0x093F8436
    b	.L_return
    .ltorg
.L_case_9:
    ldr	r0, =0x093F8440
    b	.L_return
    .ltorg
.L_case_10:
    ldr	r0, =0x093F8452
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
