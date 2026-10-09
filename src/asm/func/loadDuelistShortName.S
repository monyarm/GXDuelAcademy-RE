.file "loadDuelistShortName.S"
.thumb
LoadDuelistShortName:
    add	r1, r0, #0
    cmp	r1, #0
    bne	.L_skip
    ldr	r0, =0x02004CC8
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r1, #35
    bls	.L_skip_2
    movs	r0, #0
    b	.L_return
.L_skip_2:
    ldr	r0, =0x097F0C58
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
