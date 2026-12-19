.file "addOamEntry.S"
.thumb
AddOamEntry:
    push	{r4, r5, r6, lr}
    mov	r6, sl
    mov	r5, r9
    mov	r4, r8
    push	{r4, r5, r6}
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsr	r3, r0, #16
    mov	r9, r3
    movs	r6, #255
    lsl	r6, r6, #8
    and	r6, r1
    lsl	r1, r1, #8
    ldr	r4, =0xFFFFFE00
    add	r3, r4, #0
    and	r1, r3
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r5, =SysState
    mov	r8, r5
    movs	r3, #222
    lsl	r3, r3, #1
    add	r8, r3
    mov	r4, r8
    ldr	r5, [r4, #0]
    movs	r3, #128
    lsl	r3, r3, #3
    mov	sl, r3
    add	r3, r5, r3
    ldrb	r3, [r3, #0]
    lsl	r4, r3, #3
    add	r4, r4, r5
    movs	r3, #255
    mov	r5, r9
    and	r5, r3
    orr	r6, r5
    strh	r6, [r4, #0]
    lsl	r0, r0, #23
    lsr	r0, r0, #23
    orr	r1, r0
    strh	r1, [r4, #2]
    strh	r2, [r4, #4]
    mov	r1, r8
    ldr	r0, [r1, #0]
    add	r0, sl
    ldrb	r1, [r0, #0]
    add	r1, #1
    strb	r1, [r0, #0]
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
