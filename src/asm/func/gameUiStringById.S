.file "gameUiStringById.S"
.thumb
GameUiStringById:
    add	r2, r0, #0
    sub	r1, r2, #1
    ldr	r0, =0x000011A9
    cmp	r1, r0
    bls	.L_skip
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r1, =ui_string_offsets_en
    lsl	r0, r2, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    ldr	r1, =EVENT_DATA
    add	r0, r0, r1
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
