.file "getMiscStrings.S"
.thumb
GetMiscStrings:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    cmp	r1, #120
    bcs	.L_skip
    ldr	r0, =type_ptr_table_ui
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    bx	lr
