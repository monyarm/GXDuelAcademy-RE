.file "_F_080D4038.S"
.thumb
F_080D4038:
    push	{r4, r5, lr}
    ldr	r4, =CardListData
    bl	F_080B72F4
    ldr	r1, =CardListData_unk_E18C
    add	r2, r4, r1
    movs	r3, #160
    lsl	r3, r3, #4
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r5, =CardListScreen
    ldr	r1, =CardListHalf_unk_70C0_0
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #12
    lsr	r0, r0, #24
    lsl	r0, r0, #1
    ldr	r2, =CardListHalf_unk_70A8
    add	r4, r4, r2
    add	r0, r0, r4
    ldr	r3, =0x00001821
    add	r5, r5, r3
    movs	r1, #15
    ldrb	r0, [r0, #0]
    and	r1, r0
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
    .ltorg
