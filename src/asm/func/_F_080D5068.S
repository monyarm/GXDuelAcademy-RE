.file "_F_080D5068.S"
.thumb
F_080D5068:
    push	{lr}
    lsl	r0, r0, #16
    ldr	r1, =CardListData
    lsr	r0, r0, #14
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    lsr	r0, r0, #11
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    movs	r0, #127
    and	r2, r0
    cmp	r2, #99
    bls	.L_skip
    movs	r2, #99
.L_skip:
    ldr	r0, =CardListScreen + 0xC8C
    ldr	r3, =0x000090AA
    add	r1, r3, #0
    strh	r1, [r0, #0]
    add	r0, #2
    add	r1, r2, #0
    movs	r2, #2
    movs	r3, #0
    bl	WriteNumberToMap
    ldr	r0, =SysState
    movs	r2, #242
    lsl	r2, r2, #1
    add	r1, r0, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_return
    ldr	r0, =CopyCardListMaps+1
    str	r0, [r1, #0]
.L_return:
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
