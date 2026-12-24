.file "moveEventEarlier.S"
.thumb
MoveEventEarlier:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    add	r6, r1, #0
    add	r5, r0, #0
    movs	r4, #0
    bl	FindSaveDay
    add	r1, r0, #0
    cmp	r1, #0
    bne	.L_skip
    movs	r0, #0
    b	.L_return
.L_skip:
    ldr	r0, =SaveData
    lsl	r1, r1, #3
    add	r1, r1, r0
    ldr	r2, =0x00004F04
    add	r0, r1, r2
    ldrh	r7, [r0, #0]
    add	r0, r2, #0
    add	r0, r0, r1
    mov	r8, r0
.L_loop:
    add	r4, #1
    sub	r0, r5, r4
    add	r1, r6, #0
    bl	FindSaveDay
    cmp	r0, #0
    bne	.L_loop
    sub	r0, r7, r4
    mov	r1, r8
    strh	r0, [r1, #0]
    bl	SortSaveDays
    bl	UpdateHeadChecksum
    movs	r0, #1
.L_return:
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
