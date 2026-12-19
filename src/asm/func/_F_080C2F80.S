.file "_F_080C2F80.S"
.thumb
F_080C2F80:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    ldr	r0, =SysState
    movs	r1, #254
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r1, r0, #4
    movs	r0, #3
    and	r1, r0
    lsl	r1, r1, #16
    lsr	r0, r1, #16
    movs	r2, #1
    and	r0, r2
    movs	r2, #11
    mul	r2, r0
    lsr	r1, r1, #17
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #6
    add	r2, r2, r0
    movs	r3, #128
    lsl	r3, r3, #2
    add	r7, r2, r3
    movs	r4, #16
    movs	r5, #168
    lsl	r5, r5, #14
    add	r0, r4, #0
    orr	r0, r5
    ldr	r1, =0x000040C0
    movs	r2, #168
    lsl	r2, r2, #8
    add	r3, r2, #0
    add	r2, r7, #0
    orr	r2, r3
    bl	AddOamEntry
    movs	r3, #80
    mov	r8, r3
    mov	r0, r8
    orr	r0, r5
    ldr	r1, =0x00008080
    add	r2, r7, #0
    add	r2, #8
    ldr	r3, =0xFFFFA800
    mov	r9, r3
    mov	r3, r9
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    movs	r6, #96
    add	r0, r6, #0
    orr	r0, r5
    ldr	r1, =0x00008040
    add	r2, r7, #0
    add	r2, #10
    mov	r3, r9
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    bl	AddOamEntry
    movs	r5, #148
    lsl	r5, r5, #15
    orr	r4, r5
    movs	r0, #129
    lsl	r0, r0, #7
    mov	sl, r0
    add	r2, r7, #0
    add	r2, #128
    mov	r1, r9
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    mov	r1, sl
    bl	AddOamEntry
    movs	r0, #48
    orr	r0, r5
    add	r2, r7, #0
    add	r2, #132
    mov	r3, r9
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r1, sl
    bl	AddOamEntry
    mov	r0, r8
    orr	r0, r5
    mov	r8, r0
    add	r2, r7, #0
    add	r2, #136
    mov	r1, r9
    orr	r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    movs	r1, #64
    bl	AddOamEntry
    orr	r6, r5
    movs	r1, #128
    lsl	r1, r1, #8
    add	r2, r7, #0
    add	r2, #138
    mov	r3, r9
    orr	r2, r3
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r6, #0
    bl	AddOamEntry
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
