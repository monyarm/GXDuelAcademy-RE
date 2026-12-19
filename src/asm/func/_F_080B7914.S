.file "_F_080B7914.S"
.thumb
F_080B7914:
    push	{r4, r5, lr}
    ldr	r5, =CardListData
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r0, r5, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    ldr	r1, =CARD_LIST_HALF_SIZE
    add	r4, r0, #0
    mul	r4, r1
    add	r4, r4, r5
    bl	F_080B72F4
    ldr	r2, =CardListData_unk_E18C
    add	r5, r5, r2
    strh	r0, [r5, #0]
    ldr	r5, =CardListScreen
    ldr	r1, =0x000070C0
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r2, =0x000070A8
    add	r4, r4, r2
    add	r4, r4, r0
    ldr	r0, =0x00001821
    add	r5, r5, r0
    movs	r1, #15
    ldrb	r4, [r4, #0]
    and	r1, r4
    lsl	r1, r1, #2
    movs	r0, #61
    neg	r0, r0
    ldrb	r2, [r5, #0]
    and	r0, r2
    orr	r0, r1
    strb	r0, [r5, #0]
    bl	F_080B7634
    ldrb	r5, [r5, #0]
    lsl	r1, r5, #26
    lsr	r1, r1, #28
    movs	r0, #3
    bl	F_080AE458
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
