.file "_F_080D7448.S"
.thumb
F_080D7448:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =shop_pack_dorothy_s_gift_dir + 0x28
    lsl	r1, r0, #4
    add	r1, r1, r2
    ldrh	r2, [r1, #4]
    mov	r8, r2
    ldrh	r1, [r1, #6]
    mov	sl, r1
    ldr	r2, =BaseMemoryAddr
    lsl	r1, r0, #2
    add	r1, r1, r2
    ldr	r2, =0x00004C08
    add	r1, r1, r2
    ldrb	r1, [r1, #0]
    lsr	r4, r1, #1
    ldr	r1, =ShopState
    lsl	r0, r0, #1
    add	r1, #6
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    mov	r9, r0
    sub	r4, r4, r0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    ldr	r0, =0x00540048
    movs	r6, #128
    lsl	r6, r6, #7
    ldr	r2, =0x0000101C
    add	r1, r6, #0
    bl	AddOamEntry
    movs	r5, #1
    str	r5, [sp, #0]
    str	r5, [sp, #4]
    mov	r0, r8
    movs	r1, #102
    movs	r2, #84
    movs	r3, #2
    bl	F_080D72D0
    ldr	r0, =0x0054006F
    ldr	r2, =0x0000101E
    movs	r1, #0
    bl	AddOamEntry
    movs	r0, #0
    str	r0, [sp, #0]
    str	r5, [sp, #4]
    mov	r0, sl
    movs	r1, #154
    movs	r2, #84
    movs	r3, #5
    bl	F_080D72D0
    ldr	r0, =0x0054009A
    ldr	r2, =0x0000101A
    add	r1, r6, #0
    bl	AddOamEntry
    ldr	r0, =0x005400B0
    ldr	r2, =0x0000101F
    movs	r1, #0
    bl	AddOamEntry
    str	r5, [sp, #0]
    movs	r0, #3
    str	r0, [sp, #4]
    add	r0, r4, #0
    movs	r1, #199
    movs	r2, #84
    movs	r3, #2
    bl	F_080D72D0
    movs	r7, #70
    movs	r4, #96
    lsl	r5, r4, #16
    orr	r7, r5
    ldr	r2, =0x00001038
    add	r0, r7, #0
    movs	r1, #64
    bl	AddOamEntry
    orr	r4, r5
    movs	r0, #128
    lsl	r0, r0, #8
    mov	r8, r0
    mov	r0, r9
    movs	r1, #10
    bl	__udivsi3
    add	r2, r0, #0
    add	r2, #1
    movs	r0, #128
    lsl	r0, r0, #6
    add	r6, r0, #0
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r4, #0
    mov	r1, r8
    bl	AddOamEntry
    movs	r7, #104
    orr	r7, r5
    mov	r0, r9
    movs	r1, #10
    bl	__umodsi3
    add	r2, r0, #0
    add	r2, #1
    orr	r2, r6
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    add	r0, r7, #0
    mov	r1, r8
    bl	AddOamEntry
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
