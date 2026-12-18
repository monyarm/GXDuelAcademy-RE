.file "_F_0809D650.S"
.thumb
F_0809D650:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    sub	sp, #132
    add	r6, r0, #0
    mov	r9, r1
    add	r0, sp, #4
    movs	r1, #128
    bl	CallsFastClearMemory
    cmp	r6, #1
    bcs	.L_skip
    movs	r6, #1
.L_skip:
    ldr	r0, =0x000003E7
    cmp	r6, r0
    bls	.L_skip_2
    add	r6, r0, #0
.L_skip_2:
    ldr	r0, =OBJ_PLTT + 0xE0
    ldr	r1, =exam_ui_palettes_table
    ldr	r1, [r1, #52]
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r5, =OBJ_VRAM + 0x3C00
    ldr	r4, =exam_ui_tiles_table
    add	r0, r6, #0
    movs	r1, #100
    bl	BiosDiv
    add	r0, #14
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
    add	r5, #64
    movs	r4, #0
    add	r0, sp, #68
    mov	r8, r0
.L_loop:
    add	r0, r5, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    movs	r1, #128
    lsl	r1, r1, #3
    add	r5, r5, r1
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop
    ldr	r5, =OBJ_VRAM + 0x3C60
    ldr	r4, =exam_ui_tiles_table
    add	r0, r6, #0
    movs	r1, #100
    bl	BiosMod
    movs	r1, #10
    bl	BiosDiv
    add	r0, #14
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
    add	r5, #64
    movs	r4, #0
.L_loop_2:
    add	r0, r5, #0
    movs	r1, #32
    bl	CallsFastClearMemory
    movs	r2, #128
    lsl	r2, r2, #3
    add	r5, r5, r2
    add	r4, #1
    cmp	r4, #3
    bls	.L_loop_2
    ldr	r5, =OBJ_VRAM + 0x3CC0
    ldr	r4, =exam_ui_tiles_table
    add	r0, r6, #0
    movs	r1, #10
    bl	BiosMod
    add	r0, #14
    lsl	r0, r0, #2
    add	r0, r0, r4
    ldr	r1, [r0, #0]
    add	r0, r5, #0
    movs	r2, #2
    movs	r3, #4
    bl	F_080E3D74
    ldr	r5, =UnkRam_03001844
    ldr	r1, =0x00280058
    ldr	r2, =0x00040008
    ldr	r3, =0x000701E0
    movs	r0, #128
    lsl	r0, r0, #2
    str	r0, [sp, #0]
    add	r0, r5, #0
    bl	F_080A8194
    add	r1, r5, #0
    sub	r1, #36
    strh	r0, [r1, #20]
    movs	r4, #0
    movs	r3, #20
    ldrsh	r0, [r1, r3]
    cmp	r4, r0
    bcs	.L_skip_3
    add	r6, r1, #0
    movs	r7, #31
    add	r2, r5, #0
    movs	r3, #96
.L_loop_3:
    ldr	r1, [r2, #0]
    add	r0, r7, #0
    ldrh	r5, [r1, #20]
    and	r0, r5
    strh	r0, [r1, #20]
    ldmia	r2!, {r1}
    add	r0, r3, #0
    ldrh	r5, [r1, #20]
    and	r0, r5
    strh	r0, [r1, #20]
    add	r4, #1
    movs	r1, #20
    ldrsh	r0, [r6, r1]
    cmp	r4, r0
    bcc	.L_loop_3
.L_skip_3:
    movs	r0, #32
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #1
    ldrb	r3, [r2, #16]
    orr	r0, r3
    strb	r0, [r2, #16]
    movs	r1, #2
    ldrb	r5, [r2, #8]
    orr	r1, r5
    strb	r1, [r2, #8]
    movs	r0, #125
    neg	r0, r0
    ldrb	r7, [r2, #15]
    and	r0, r7
    strb	r0, [r2, #15]
    ldr	r3, =font_desc_glyphs
    lsl	r0, r1, #30
    lsr	r0, r0, #31
    lsl	r0, r0, #2
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    lsl	r1, r1, #3
    add	r0, r0, r1
    add	r0, r0, r3
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r4, =text_66
    mov	r0, r9
    movs	r1, #60
    bl	BiosDiv
    add	r2, r0, #0
    mov	r0, r8
    add	r1, r4, #0
    bl	ReplaceIntegerInTemplate
    mov	r0, r9
    movs	r1, #60
    bl	BiosMod
    add	r2, r0, #0
    add	r0, sp, #4
    mov	r1, r8
    bl	ReplaceIntegerInTemplate
    add	r0, sp, #4
    bl	F_080DE72C
    movs	r4, #240
    sub	r4, r4, r0
    asr	r4, r4, #1
    ldr	r2, =0x00002107
    add	r0, r4, #0
    movs	r1, #1
    add	r3, sp, #4
    bl	F_080E03B8
    ldr	r2, =0x00000109
    add	r0, r4, #0
    movs	r1, #1
    add	r3, sp, #4
    bl	F_080E03B8
    ldr	r0, =OBJ_VRAM + 0x4C00
    movs	r1, #0
    bl	F_080E0EA4
    ldr	r0, =OBJ_PLTT + 0x1C0
    ldr	r1, =ui_system_debug_font_pal
    movs	r2, #32
    bl	F_080E1CBC
    ldr	r5, =RoomState
    movs	r1, #20
    ldrsh	r0, [r5, r1]
    lsl	r0, r0, #2
    add	r6, r5, #0
    add	r6, #36
    add	r0, r0, r6
    movs	r1, #200
    lsl	r1, r1, #15
    ldr	r2, =0x0002001E
    ldr	r3, =0x000E0260
    movs	r4, #128
    lsl	r4, r4, #2
    str	r4, [sp, #0]
    bl	F_080A8194
    strh	r0, [r5, #22]
    movs	r4, #0
    movs	r2, #22
    ldrsh	r0, [r5, r2]
    cmp	r4, r0
    bcs	.L_skip_4
    add	r3, r5, #0
    movs	r5, #31
    mov	r8, r5
    movs	r5, #96
.L_loop_4:
    movs	r7, #22
    ldrsh	r1, [r3, r7]
    add	r1, r1, r4
    lsl	r1, r1, #2
    add	r1, r1, r6
    ldr	r2, [r1, #0]
    mov	r0, r8
    ldrh	r7, [r2, #20]
    and	r0, r7
    strh	r0, [r2, #20]
    ldr	r1, [r1, #0]
    add	r0, r5, #0
    ldrh	r2, [r1, #20]
    and	r0, r2
    strh	r0, [r1, #20]
    add	r4, #1
    movs	r7, #22
    ldrsh	r0, [r3, r7]
    cmp	r4, r0
    bcc	.L_loop_4
.L_skip_4:
    ldr	r1, =UnkRam_03002EC0
    movs	r2, #0
    movs	r0, #10
    strh	r0, [r1, #38]
    strh	r2, [r1, #36]
    ldr	r1, =REG_WININ
    ldr	r2, =0x00003F3F
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    ldr	r3, =0x00003F0F
    add	r0, r3, #0
    strh	r0, [r1, #0]
    sub	r1, #10
    ldr	r5, =0x00007878
    add	r0, r5, #0
    strh	r0, [r1, #0]
    add	r1, #4
    ldr	r7, =0x00005050
    add	r0, r7, #0
    strh	r0, [r1, #0]
    movs	r2, #128
.L_loop_5:
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #128
    lsl	r3, r3, #6
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    add	sp, #132
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
