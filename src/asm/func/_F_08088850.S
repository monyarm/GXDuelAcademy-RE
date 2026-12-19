.file "_F_08088850.S"
.thumb
F_08088850:
    push	{r4, r5, r6, lr}
    ldr	r5, =CardListData
    movs	r4, #0
    ldr	r1, =CardListData_unk_70BE_0
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bge	.L_skip
    ldr	r6, =CardListParams
.L_loop:
    lsl	r1, r4, #1
    ldr	r2, =CardListData_unk_12E8
    add	r0, r5, r2
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #2
    add	r1, r5, r1
    lsl	r2, r4, #2
    ldr	r0, [r6, #4]
    add	r0, r0, r2
    movs	r2, #4
    bl	LoadDataInWordChuncks
    add	r4, #1
    ldr	r3, =CardListData_unk_70BE_0
    add	r0, r5, r3
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    ldr	r2, =CardListParams
    ldr	r1, =CardListData_unk_70BE_0
    add	r0, r5, r1
    ldr	r1, =0x000003FF
    ldrh	r0, [r0, #0]
    and	r1, r0
    lsl	r1, r1, #1
    ldr	r0, =0xFFFFF801
    ldrh	r3, [r2, #0]
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .ltorg
