.file "_F_080B4E2C.S"
.thumb
F_080B4E2C:
    push	{r4, r5, r6, lr}
    ldr	r3, =CardListData
    ldr	r0, =2 * CARD_LIST_HALF_SIZE
    add	r6, r3, r0
    ldr	r1, [r6, #0]
    lsl	r1, r1, #13
    lsr	r2, r1, #28
    ldr	r0, =CARD_LIST_HALF_SIZE
    add	r4, r2, #0
    mul	r4, r0
    add	r4, r4, r3
    ldr	r5, =CardListScreen
    ldr	r2, =CardListScreen_unk_1818_0
    add	r3, r5, r2
    movs	r0, #63
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    movs	r2, #18
    orr	r0, r2
    strb	r0, [r3, #0]
    lsr	r1, r1, #28
    lsl	r1, r1, #2
    add	r1, r1, r5
    ldr	r0, =0x00001804
    add	r1, r1, r0
    ldr	r0, [r1, #0]
    ldr	r2, =0xFFFC003F
    and	r0, r2
    str	r0, [r1, #0]
    ldr	r0, [r6, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, =0x00001806
    add	r0, r0, r1
    ldr	r1, =0xFFFFFC03
    ldrh	r2, [r0, #0]
    and	r1, r2
    movs	r2, #8
    orr	r1, r2
    strh	r1, [r0, #0]
    ldr	r0, =0x000070C0
    add	r4, r4, r0
    ldr	r1, =0x00000FFF
    add	r0, r1, #0
    ldrh	r2, [r4, #0]
    orr	r0, r2
    strh	r0, [r4, #0]
    movs	r0, #0
    bl	F_080AF904
    bl	F_080B986C
    movs	r0, #4
    bl	SetCardMotion
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
