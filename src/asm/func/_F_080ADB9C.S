.file "_F_080ADB9C.S"
.thumb
F_080ADB9C:
    push	{r4, r5, r6, lr}
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6}
    ldr	r4, =CardListScreen
    ldr	r0, =0x00001821
    add	r4, r4, r0
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #26
    lsr	r1, r0, #28
    add	r0, r1, #0
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r2, r2, #3
    add	r2, #36
    movs	r0, #192
    lsl	r0, r0, #14
    orr	r2, r0
    movs	r0, #2
    bl	F_080AE5A8
    ldrb	r4, [r4, #0]
    lsl	r1, r4, #26
    lsr	r1, r1, #28
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #3
    add	r0, #23
    movs	r1, #67
    bl	F_080B0D7C
    movs	r4, #136
    lsl	r4, r4, #15
    movs	r5, #24
    add	r0, r4, #0
    orr	r0, r5
    ldr	r1, =0x000040C0
    mov	r9, r1
    ldr	r2, =0x000034A0
    bl	AddOamEntry
    movs	r0, #88
    mov	r8, r0
    orr	r4, r0
    ldr	r2, =0x000034A8
    add	r0, r4, #0
    movs	r1, #128
    bl	AddOamEntry
    movs	r4, #128
    lsl	r4, r4, #15
    ldr	r0, =0x00400010
    ldr	r6, =0x00008040
    ldr	r2, =0x00004420
    add	r1, r6, #0
    bl	AddOamEntry
    add	r0, r4, #0
    orr	r0, r5
    ldr	r5, =0x00004421
    mov	r1, r9
    add	r2, r5, #0
    bl	AddOamEntry
    add	r0, r4, #0
    mov	r1, r8
    orr	r0, r1
    movs	r1, #128
    add	r2, r5, #0
    bl	AddOamEntry
    movs	r0, #120
    orr	r4, r0
    ldr	r2, =0x0000442B
    add	r0, r4, #0
    add	r1, r6, #0
    bl	AddOamEntry
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
