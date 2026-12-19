.file "_F_080D2AF0.S"
.thumb
F_080D2AF0:
    push	{r4, r5, lr}
    ldr	r3, =CardListData
    ldr	r2, =UnkRam_0203B630
    ldr	r0, =0x000017A4
    add	r2, r2, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFFE01FF
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #5
    orr	r0, r1
    str	r0, [r2, #0]
    ldr	r5, =CardListScreen
    ldr	r1, =2 * CARD_LIST_HALF_SIZE
    add	r4, r3, r1
    ldr	r0, [r4, #0]
    lsl	r0, r0, #13
    lsr	r0, r0, #28
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r2, =0x00001804
    add	r0, r0, r2
    ldr	r1, [r0, #0]
    ldr	r2, =0xFFFC003F
    and	r1, r2
    str	r1, [r0, #0]
    ldr	r0, [r4, #0]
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
    ldr	r0, =CardListHalf_unk_70C0_0
    add	r3, r3, r0
    ldr	r1, =0x00000FFF
    add	r0, r1, #0
    ldrh	r2, [r3, #0]
    orr	r0, r2
    strh	r0, [r3, #0]
    movs	r0, #0
    bl	F_080AF904
    movs	r0, #4
    bl	F_080B8B58
    bl	F_080D4984
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
