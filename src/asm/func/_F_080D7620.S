.file "_F_080D7620.S"
.thumb
F_080D7620:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    sub	sp, #8
    lsl	r0, r0, #16
    ldr	r1, =shop_pack_dorothy_s_gift_dir + 0x28
    lsr	r0, r0, #12
    add	r0, r0, r1
    ldrh	r5, [r0, #4]
    ldrh	r0, [r0, #6]
    mov	r8, r0
    ldr	r0, =0x00540048
    movs	r6, #128
    lsl	r6, r6, #7
    ldr	r2, =0x0000101C
    add	r1, r6, #0
    bl	AddOamEntry
    movs	r4, #1
    str	r4, [sp, #0]
    str	r4, [sp, #4]
    add	r0, r5, #0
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
    str	r4, [sp, #4]
    mov	r0, r8
    movs	r1, #154
    movs	r2, #84
    movs	r3, #5
    bl	F_080D72D0
    ldr	r0, =0x0054009A
    ldr	r2, =0x0000101A
    add	r1, r6, #0
    bl	AddOamEntry
    add	sp, #8
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
