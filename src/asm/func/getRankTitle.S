.file "getRankTitle.S"
.thumb
GetRankTitle:
    add	r1, r0, #0
    sub	r0, r1, #1
    cmp	r0, #12
    bls	.L_skip
    ldr	r0, =rank_titles
    ldr	r0, [r0, #52]
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =rank_titles
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, [r1, #0]
.L_return:
    bx	lr
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
