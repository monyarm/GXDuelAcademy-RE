.file "_F_080A56B4.S"
.thumb
F_080A56B4:
    push	{r4, r5, r6, r7, lr}
    sub	sp, #4
    add	r6, r0, #0
    ldr	r0, =SysState
    movs	r1, #238
    lsl	r1, r1, #1
    add	r0, r0, r1
    ldr	r7, [r0, #0]
    cmp	r6, #1
    bcs	.L_skip
    movs	r6, #1
.L_skip:
    cmp	r6, #99
    bls	.L_skip_2
    movs	r6, #99
.L_skip_2:
    ldr	r0, =OBJ_VRAM + 0x2E80
    ldr	r5, =exam_ui_tiles_table
    ldr	r1, [r5, #52]
    movs	r2, #4
    movs	r3, #4
    bl	F_080E3D74
    cmp	r6, #9
    bhi	.L_skip_3
    ldr	r5, =OBJ_VRAM + 0x2F00
    movs	r4, #0
    add	r6, #14
.L_loop:
    add	r0, r5, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    movs	r2, #128
    lsl	r2, r2, #3
    add	r5, r5, r2
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
    ldr	r5, =OBJ_VRAM + 0x2F60
    movs	r4, #0
.L_loop_2:
    add	r0, r5, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    movs	r0, #128
    lsl	r0, r0, #3
    add	r5, r5, r0
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop_2
    ldr	r0, =OBJ_VRAM + 0x2F20
    ldr	r2, =exam_ui_tiles_table
    lsl	r1, r6, #2
    add	r1, r1, r2
    ldr	r1, [r1, #0]
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
    b	.L_skip_4
    .ltorg
.L_skip_3:
    ldr	r4, =OBJ_VRAM + 0x2F00
    add	r0, r6, #0
    movs	r1, #10
    bl	BiosDiv
    add	r0, #14
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
    add	r4, #64
    add	r0, r6, #0
    movs	r1, #10
    bl	BiosMod
    add	r0, #14
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r1, [r0, #0]
    add	r0, r4, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
.L_skip_4:
    ldr	r0, =OBJ_PLTT
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #52]
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r1, =0x0000051C
    add	r5, r7, r1
    ldr	r1, =0x00180040
    ldr	r2, =0x00040008
    movs	r3, #186
    lsl	r3, r3, #1
    movs	r0, #128
    lsl	r0, r0, #2
    str	r0, [sp, #0]
    add	r0, r5, #0
    bl	F_080A8194
    ldr	r2, =0x0000052C
    add	r1, r7, r2
    strh	r0, [r1, #0]
    movs	r4, #0
    cmp	r4, r0
    bcs	.L_skip_5
    movs	r6, #31
    add	r2, r5, #0
    movs	r5, #96
    add	r3, r1, #0
.L_loop_3:
    ldr	r1, [r2, #0]
    add	r0, r6, #0
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    ldmia	r2!, {r1}
    add	r0, r5, #0
    ldrh	r7, [r1, #20]
    and	r0, r7
    strh	r0, [r1, #20]
    add	r4, #1
    ldrh	r0, [r3, #0]
    cmp	r4, r0
    bcc	.L_loop_3
.L_skip_5:
    add	sp, #4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
