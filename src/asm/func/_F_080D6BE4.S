.file "_F_080D6BE4.S"
.thumb
F_080D6BE4:
    push	{r4, r5, lr}
    ldr	r4, =ScreenWork
    ldrb	r0, [r4, #8]
    lsl	r1, r0, #28
    lsr	r1, r1, #28
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #131
    movs	r1, #252
    lsl	r1, r1, #14
    orr	r0, r1
    ldr	r5, =0x000044C6
    movs	r1, #0
    add	r2, r5, #0
    bl	AddOamEntry
    ldrb	r4, [r4, #8]
    lsl	r1, r4, #28
    lsr	r1, r1, #28
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #2
    add	r0, #131
    movs	r1, #174
    lsl	r1, r1, #15
    orr	r0, r1
    movs	r3, #128
    lsl	r3, r3, #6
    movs	r1, #0
    add	r2, r5, #0
    bl	F_080E347C
    ldr	r0, =0x004C0077
    ldr	r4, =0x000044C7
    movs	r3, #128
    lsl	r3, r3, #5
    movs	r1, #0
    add	r2, r4, #0
    bl	F_080E347C
    ldr	r0, =0x004C00E1
    movs	r1, #0
    add	r2, r4, #0
    bl	AddOamEntry
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
