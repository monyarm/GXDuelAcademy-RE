.file "_F_080888C0.S"
.thumb
F_080888C0:
    push	{r4, lr}
    lsl	r0, r0, #16
    lsr	r4, r0, #16
    lsl	r0, r4, #2
    ldr	r1, =CardListData
    add	r0, r0, r1
    ldr	r3, =Duelist
    ldr	r2, [r0, #0]
    lsl	r2, r2, #13
    lsr	r2, r2, #24
    movs	r1, #127
    and	r1, r2
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    lsr	r2, r2, #7
    ldr	r1, =DUELIST_SIZE
    mul	r1, r2
    add	r0, r0, r1
    add	r0, r0, r3
    add	r0, #59
    ldrb	r2, [r0, #0]
    ldr	r1, =CardListParams
    ldrh	r3, [r1, #8]
    lsl	r0, r3, #20
    lsr	r0, r0, #20
    cmp	r0, #8
    beq	.L_skip
    cmp	r0, #9
    bne	.L_return
    lsl	r0, r4, #1
    add	r1, #12
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    sub	r0, r2, r0
    b	.L_skip_2
    .ltorg
.L_skip:
    lsl	r0, r4, #1
    add	r1, #12
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    add	r0, r0, r2
.L_skip_2:
    lsl	r0, r0, #16
    lsr	r2, r0, #16
    ldr	r4, =CardListScreen + 0xC8C
    ldr	r1, =0x0000D2DD
    add	r0, r1, #0
    strh	r0, [r4, #0]
    add	r4, #2
    cmp	r2, #99
    bhi	.L_skip_3
    add	r0, r4, #0
    add	r1, r2, #0
    movs	r2, #2
    movs	r3, #0
    bl	WriteNumberToMap
    movs	r0, #0
    strh	r0, [r4, #4]
    b	.L_skip_4
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    add	r0, r4, #0
    add	r1, r2, #0
    movs	r2, #3
    movs	r3, #0
    bl	WriteNumberToMap
.L_skip_4:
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
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
