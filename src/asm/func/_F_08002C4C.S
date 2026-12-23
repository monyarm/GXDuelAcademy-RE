.file "_F_08002C4C.S"
.thumb
F_08002C4C:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r5, r1, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    ldr	r6, =VRAM + 0x1C00
    ldr	r7, =0x0000021E
    movs	r0, #14
    movs	r1, #2
    bl	InitTextCanvas
    add	r0, r4, #0
    add	r1, r5, #0
    bl	F_08002B88
    ldr	r0, =VRAM + 0x83C0
    movs	r1, #0
    bl	CopyTextToBg
    movs	r0, #0
.L_loop_2:
    add	r5, r6, #0
    add	r5, #64
    add	r4, r0, #1
    add	r2, r6, #0
    movs	r3, #13
.L_loop:
    add	r1, r7, #0
    add	r0, r1, #1
    lsl	r0, r0, #16
    lsr	r7, r0, #16
    strh	r1, [r2, #0]
    add	r2, #2
    sub	r3, #1
    cmp	r3, #0
    bge	.L_loop
    add	r6, r5, #0
    add	r0, r4, #0
    cmp	r0, #1
    ble	.L_loop_2
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
