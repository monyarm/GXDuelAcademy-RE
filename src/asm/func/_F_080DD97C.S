.file "_F_080DD97C.S"
.thumb
    lsl	r0, r0, #16
    lsr	r1, r0, #16
    cmp	r1, #0
    bne	.L_skip
    ldr	r0, =table_17D759C
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =token_records
    sub	r1, #1
    lsl	r1, r1, #4
    add	r1, r1, r0
    ldr	r0, =token_names
    ldrh	r1, [r1, #4]
    add	r0, r1, r0
.L_return:
    bx	lr
    .ltorg
