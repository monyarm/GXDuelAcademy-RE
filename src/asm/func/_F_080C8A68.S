.file "_F_080C8A68.S"
.thumb
    push	{r4, r5, r6, lr}
    ldr	r4, =TimedDuelScreen
    add	r0, r4, #0
    movs	r1, #10
    bl	FastClearMemory
    movs	r5, #0
    ldr	r0, =BaseMemoryAddr
    add	r6, r4, #0
    ldr	r1, =0x00005E44
    add	r4, r0, r1
.L_loop:
    ldrb	r1, [r4, #0]
    lsl	r0, r1, #30
    cmp	r0, #0
    bge	.L_skip
    add	r0, r5, #0
    bl	F_0807A050
    sub	r0, #1
    lsl	r0, r0, #1
    add	r0, r0, r6
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
.L_skip:
    add	r4, #4
    add	r5, #1
    cmp	r5, #99
    ble	.L_loop
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
