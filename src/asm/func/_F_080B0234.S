.file "_F_080B0234.S"
.thumb
F_080B0234:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    add	r4, r0, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    bl	F_080B01AC
    ldr	r5, =CardListData
    ldr	r0, =BaseMemoryAddr
    mov	r8, r0
    ldrb	r1, [r0, #1]
    lsl	r2, r1, #26
    ldr	r3, =0x0000E18A
    add	r6, r5, r3
    movs	r0, #15
    lsr	r2, r2, #27
    and	r2, r0
    lsl	r2, r2, #3
    movs	r1, #121
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r3, [r6, #0]
    and	r0, r3
    orr	r0, r2
    strb	r0, [r6, #0]
    ldr	r0, =0x0000E189
    add	r2, r5, r0
    ldrb	r3, [r2, #0]
    and	r1, r3
    movs	r0, #8
    orr	r1, r0
    strb	r1, [r2, #0]
    movs	r0, #0
    bl	F_080AAEEC
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #25
    lsr	r1, r1, #28
    movs	r0, #1
    bl	F_080AB268
    ldr	r0, =CardListData_unk_E188_0
    add	r5, r5, r0
    movs	r0, #1
    and	r4, r0
    lsl	r4, r4, #1
    movs	r0, #3
    neg	r0, r0
    ldrb	r1, [r5, #0]
    and	r0, r1
    orr	r0, r4
    strb	r0, [r5, #0]
    ldr	r2, =CardListScreen
    ldr	r3, =0x00004CE8
    add	r8, r3
    mov	r4, r8
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #30
    ldr	r0, =CardListScreen_unk_1903_0
    add	r3, r2, r0
    lsr	r1, r1, #30
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, [r5, #0]
    ldr	r1, =0xFFF87FFF
    and	r0, r1
    str	r0, [r5, #0]
    ldr	r0, =CardListScreen_unk_180C_0
    add	r2, r2, r0
    movs	r0, #31
    neg	r0, r0
    ldrb	r1, [r2, #0]
    and	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #0]
    bl	F_080ABE58
    bl	F_080BA09C
    movs	r0, #1
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
