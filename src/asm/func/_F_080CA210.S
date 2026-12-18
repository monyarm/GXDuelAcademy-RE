.file "_F_080CA210.S"
.thumb
F_080CA210:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    ldr	r5, =VRAM + 0xD800
    movs	r4, #128
    lsl	r4, r4, #4
    add	r0, r5, #0
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xE800
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xB800
    add	r1, r4, #0
    bl	FastClearMemory
    ldr	r0, =VRAM + 0xC800
    add	r1, r4, #0
    bl	FastClearMemory
    movs	r1, #161
    lsl	r1, r1, #5
    ldr	r3, =bg_puzzle_map_2
    movs	r0, #1
    str	r0, [sp, #0]
    add	r0, r7, #0
    add	r2, r5, #0
    bl	F_080C9DA4
    add	r0, r7, #4
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #130
    lsl	r1, r1, #2
    ldr	r4, =VRAM + 0xB806
    ldr	r3, =0x00000301
    add	r2, r4, #0
    bl	F_080C9D34
    add	r0, r7, #6
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    movs	r1, #134
    lsl	r1, r1, #2
    ldr	r3, =0x00000311
    add	r2, r4, #0
    bl	F_080C9D34
    movs	r6, #0
    add	r5, r7, #0
    add	r5, #9
    movs	r4, #3
.L_loop:
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    ldr	r1, =0x00000341
    add	r3, r6, r1
    lsl	r3, r3, #16
    lsr	r3, r3, #16
    ldr	r1, =0x00000206
    ldr	r2, =VRAM + 0xB82A
    bl	F_080C9D34
    add	r6, #12
    add	r5, #2
    sub	r4, #1
    cmp	r4, #0
    bge	.L_loop
    movs	r4, #0
    add	r5, r7, #0
    add	r5, #11
.L_loop_2:
    lsl	r0, r5, #16
    lsr	r0, r0, #16
    lsl	r3, r4, #21
    ldr	r1, =0x03710000
    add	r3, r3, r1
    lsr	r3, r3, #16
    movs	r1, #132
    lsl	r1, r1, #2
    ldr	r2, =VRAM + 0xB806
    bl	F_080C9D34
    add	r5, #2
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop_2
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
