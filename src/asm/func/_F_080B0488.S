.file "_F_080B0488.S"
.thumb
F_080B0488:
    push	{r4, r5, r6, lr}
    bl	F_080B01AC
    ldr	r5, =CardListData
    ldr	r0, =0x0000E189
    add	r3, r5, r0
    movs	r1, #121
    neg	r1, r1
    add	r0, r1, #0
    ldrb	r2, [r3, #0]
    and	r0, r2
    movs	r2, #24
    orr	r0, r2
    strb	r0, [r3, #0]
    ldr	r6, =BaseMemoryAddr
    ldrb	r4, [r6, #1]
    lsl	r0, r4, #26
    ldr	r2, =0x0000E18A
    add	r4, r5, r2
    movs	r2, #15
    lsr	r0, r0, #27
    and	r0, r2
    lsl	r0, r0, #3
    ldrb	r2, [r4, #0]
    and	r1, r2
    orr	r1, r0
    strb	r1, [r4, #0]
    lsl	r1, r1, #25
    lsr	r1, r1, #28
    movs	r0, #0
    bl	F_080AB400
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #25
    lsr	r1, r1, #28
    movs	r0, #1
    bl	F_080AB528
    ldr	r3, =CardListScreen
    ldr	r4, =0x00004CE8
    add	r6, r6, r4
    ldrb	r6, [r6, #0]
    lsl	r1, r6, #30
    ldr	r0, =CardListScreen_unk_1903_0
    add	r2, r3, r0
    lsr	r1, r1, #30
    movs	r0, #4
    neg	r0, r0
    ldrb	r4, [r2, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r2, #0]
    ldr	r0, =CardListData_unk_E188_0
    add	r2, r5, r0
    ldr	r0, [r2, #0]
    ldr	r1, =0xFFF87FFF
    and	r0, r1
    str	r0, [r2, #0]
    ldr	r1, =CardListScreen_unk_180C_0
    add	r3, r3, r1
    movs	r0, #31
    neg	r0, r0
    ldrb	r2, [r3, #0]
    and	r0, r2
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r3, #0]
    bl	F_080ABE58
    ldr	r4, =CardListData_unk_E194
    add	r0, r5, r4
    ldrb	r1, [r0, #0]
    ldr	r2, =CardListData_unk_E198
    add	r0, r5, r2
    strh	r1, [r0, #0]
    add	r4, #1
    add	r0, r5, r4
    ldrb	r0, [r0, #0]
    ldr	r1, =CardListData_unk_E19A
    add	r5, r5, r1
    strh	r0, [r5, #0]
    bl	F_080BA09C
    movs	r0, #1
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
