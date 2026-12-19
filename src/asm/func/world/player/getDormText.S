.file "getDormText.S"
.thumb
GetDormText:
    add	r1, r0, #0
    cmp	r1, #2
    bls	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =rank_titles + 0x38
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    bx	lr
    .ltorg
