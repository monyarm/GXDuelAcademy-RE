.file "_F_080A5D54.S"
.thumb
F_080A5D54:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r4, r0, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r5, [r0, #0]
    ldr	r0, =OBJ_VRAM + 0x2E80
    ldr	r1, =exam_ui_tiles_table
    add	r4, #10
    lsl	r4, r4, #2
    add	r1, r4, r1
    ldr	r1, [r1, #0]
    movs	r2, #12
    movs	r3, #4
    bl	LoadTiles2D
    ldr	r0, =OBJ_PLTT
    ldr	r1, =exam_ui_palettes_table
    add	r4, r4, r1
    ldr	r1, [r4, #0]
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r7, =0x0000051C
    add	r4, r5, r7
    ldr	r1, =0x00400048
    ldr	r2, =0x0004000C
    movs	r3, #186
    lsl	r3, r3, #1
    movs	r0, #128
    lsl	r0, r0, #2
    str	r0, [sp, #0]
    add	r0, r4, #0
    bl	F_080A8194
    ldr	r1, =0x0000052C
    add	r5, r5, r1
    strh	r0, [r5, #0]
    movs	r3, #0
    cmp	r3, r0
    bcs	.L_skip
    movs	r6, #31
    add	r2, r4, #0
    movs	r4, #96
.L_loop:
    ldr	r1, [r2, #0]
    add	r0, r6, #0
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    ldmia	r2!, {r1}
    add	r0, r4, #0
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    add	r3, #1
    ldrh	r0, [r5, #0]
    cmp	r3, r0
    bcc	.L_loop
.L_skip:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
