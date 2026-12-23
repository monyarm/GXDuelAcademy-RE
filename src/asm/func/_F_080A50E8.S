.file "_F_080A50E8.S"
.thumb
F_080A50E8:
    push	{r4, r5, r6, r7, lr}
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r6, =VRAM + 0x4040
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r1, [r2, #0]
    ldr	r0, =0x0000FBFF
    and	r0, r1
    strh	r0, [r2, #0]
    movs	r4, #0
    movs	r2, #150
    lsl	r2, r2, #2
    add	r0, r5, r2
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bcs	.L_skip
    movs	r7, #128
    lsl	r7, r7, #13
.L_loop:
    lsl	r1, r4, #1
    ldr	r2, =0x0000025A
    add	r0, r5, r2
    add	r0, r0, r1
    movs	r1, #0
    ldrsh	r0, [r0, r1]
    lsr	r2, r7, #16
    add	r1, r6, #0
    movs	r3, #0
    bl	F_080A60A0
    movs	r2, #200
    lsl	r2, r2, #3
    add	r6, r6, r2
    movs	r0, #128
    lsl	r0, r0, #15
    add	r7, r7, r0
    add	r4, #1
    movs	r1, #150
    lsl	r1, r1, #2
    add	r0, r5, r1
    ldrh	r0, [r0, #0]
    cmp	r4, r0
    bcc	.L_loop
.L_skip:
    ldr	r6, =VRAM + 0x5300
    ldr	r5, =exam_ui_tiles_table
    ldr	r1, [r5, #96]
    movs	r4, #192
    lsl	r4, r4, #1
    add	r0, r6, #0
    movs	r2, #0
    add	r3, r4, #0
    bl	Unpack4bppTo8bpp
    add	r6, r6, r4
    ldr	r1, [r5, #100]
    add	r0, r6, #0
    movs	r2, #0
    add	r3, r4, #0
    bl	Unpack4bppTo8bpp
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
