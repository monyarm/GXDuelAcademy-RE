.file "_F_080D1C48.S"
.thumb
F_080D1C48:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    add	r4, r0, #0
    mov	r8, r1
    mov	r9, r2
    add	r5, r3, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    mov	r0, r8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    mov	r1, r9
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	r9, r1
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    ldr	r3, =0xFFFFFF00
    add	r1, r5, r3
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r1, r5, #0
    bl	__divsi3
    sub	r7, r4, r0
    mov	r0, r9
    lsl	r2, r0, #23
    movs	r1, #128
    lsl	r1, r1, #17
    add	r2, r2, r1
    lsr	r2, r2, #16
    ldr	r0, =SysState
    movs	r3, #222
    lsl	r3, r3, #1
    add	r0, r0, r3
    ldr	r1, [r0, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    add	r0, r1, r3
    ldrb	r0, [r0, #0]
    lsl	r6, r0, #3
    add	r6, r6, r1
    add	r4, #4
    mov	r0, r8
    add	r0, #12
    lsl	r0, r0, #16
    orr	r4, r0
    movs	r1, #128
    lsl	r1, r1, #4
    add	r0, r1, #0
    orr	r2, r0
    movs	r3, #128
    lsl	r3, r3, #17
    mov	sl, r3
    mov	r0, sl
    orr	r0, r5
    mov	sl, r0
    add	r0, r4, #0
    movs	r1, #128
    mov	r3, sl
    bl	AddScaledOamEntry
    movs	r1, #128
    lsl	r1, r1, #6
    add	r0, r1, #0
    ldrh	r3, [r6, #0]
    orr	r0, r3
    strh	r0, [r6, #0]
    mov	r0, r9
    lsl	r2, r0, #1
    add	r2, r9
    add	r2, #1
    lsl	r2, r2, #16
    mov	r1, r8
    lsl	r1, r1, #16
    orr	r7, r1
    lsr	r2, r2, #4
    ldr	r0, =0x00000802
    orr	r2, r0
    add	r0, r7, #0
    movs	r1, #192
    mov	r3, sl
    bl	AddScaledOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
