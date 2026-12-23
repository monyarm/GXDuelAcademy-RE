.file "_F_080AB8FC.S"
.thumb
F_080AB8FC:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    ldr	r0, =CardListData + 0x70C4
    mov	r8, r0
    movs	r0, #1
    movs	r1, #0
    bl	F_080AA968
    movs	r0, #1
    movs	r1, #0
    movs	r2, #0
    movs	r3, #0
    bl	F_080B7568
    ldr	r0, =0x000070C6
    add	r0, r8
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #28
    bl	ClearSavedDeck
    movs	r2, #0
    b	.L_skip
    .ltorg
.L_loop_2:
    lsl	r1, r2, #1
    ldr	r0, =0x000012E8
    add	r0, r8
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #2
    mov	r1, r8
    add	r6, r1, r0
    movs	r4, #0
    ldr	r1, [r6, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    add	r7, r2, #1
    cmp	r4, r0
    bge	.L_skip_2
    ldr	r5, =CardListData + 0xE18A
.L_loop:
    lsl	r0, r1, #11
    lsr	r0, r0, #30
    cmp	r0, r4
    ble	.L_skip_3
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #28
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    bl	F_080E5C78
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldrb	r2, [r5, #0]
    lsl	r0, r2, #25
    lsr	r0, r0, #28
    lsl	r1, r1, #21
    lsr	r1, r1, #21
    bl	F_080E5BA4
.L_skip_4:
    add	r4, #1
    ldr	r1, [r6, #0]
    lsl	r0, r1, #13
    lsr	r0, r0, #24
    cmp	r4, r0
    blt	.L_loop
.L_skip_2:
    add	r2, r7, #0
.L_skip:
    movs	r0, #150
    lsl	r0, r0, #5
    add	r0, r8
    ldrh	r0, [r0, #0]
    cmp	r2, r0
    blt	.L_loop_2
    bl	UpdateHeadChecksum
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
