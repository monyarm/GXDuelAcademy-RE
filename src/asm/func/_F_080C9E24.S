.file "_F_080C9E24.S"
.thumb
F_080C9E24:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    mov	sl, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    mov	r9, r2
    add	r0, sl
    add	r0, r9
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    str	r0, [sp, #4]
    ldr	r2, =TextState
    movs	r1, #2
    ldrb	r0, [r2, #8]
    orr	r1, r0
    strb	r1, [r2, #8]
    ldr	r3, =font_desc_glyphs
.L_loop:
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
    movs	r0, #8
    movs	r1, #2
    bl	InitTextCanvas
    movs	r0, #0
    bl	LoadDuelistFullName
    add	r3, r0, #0
    movs	r0, #2
    movs	r1, #2
    movs	r2, #135
    bl	DrawText
    ldr	r0, =VRAM + 0x6020
    movs	r1, #0
    bl	CopyTextToBg
    ldr	r6, =0x00000311
    movs	r0, #24
    movs	r1, #2
    bl	InitTextCanvas
    ldr	r0, =SaveData
    ldr	r1, =SaveData_dorm
    add	r0, r0, r1
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    cmp	r1, #2
    beq	.L_skip
    ldr	r3, =str_slifer_red
    cmp	r1, #1
    bne	.L_skip_2
    .ifdef REGION_JP
    add	r3, #18
    .else
    add	r3, #12
    .endif
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r3, =str_obelisk_blue
.L_skip_2:
    movs	r0, #2
    movs	r1, #2
    movs	r2, #135
    bl	DrawText
    lsl	r0, r6, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    movs	r4, #0
    movs	r7, #0
.L_loop_2:
    movs	r5, #0
    cmp	r4, #1
    beq	.L_skip_3
    cmp	r4, #1
    bgt	.L_skip_4
    cmp	r4, #0
    beq	.L_skip_5
    b	.L_skip_6
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r4, #2
    beq	.L_skip_7
    cmp	r4, #3
    beq	.L_skip_8
    b	.L_skip_6
.L_skip_5:
    ldr	r5, [sp, #4]
    b	.L_skip_6
.L_skip_3:
    ldr	r5, [sp, #0]
    b	.L_skip_6
.L_skip_7:
    mov	r5, sl
    b	.L_skip_6
.L_skip_8:
    mov	r5, r9
.L_skip_6:
    ldr	r1, =0x00000341
    add	r0, r7, r1
    lsl	r0, r0, #16
    lsr	r6, r0, #16
    movs	r0, #6
    movs	r1, #2
    bl	InitTextCanvas
    movs	r0, #30
    movs	r1, #3
    movs	r2, #135
    add	r3, r5, #0
    bl	F_080E089C
    lsl	r0, r6, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    add	r7, #12
    add	r4, #1
    cmp	r4, #3
    ble	.L_loop_2
    movs	r4, #0
.L_loop_3:
    cmp	r4, #1
    beq	.L_skip_9
    cmp	r4, #1
    bgt	.L_skip_10
    cmp	r4, #0
    beq	.L_skip_11
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    cmp	r4, #2
    beq	.L_skip_13
    b	.L_skip_12
.L_skip_11:
    ldr	r0, =str_written_exam
    b	.L_skip_14
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r1, =str_skill_exam
    mov	r8, r1
    b	.L_skip_12
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_13:
    ldr	r0, =str_practical_exam
.L_skip_14:
    mov	r8, r0
.L_skip_12:
    lsl	r0, r4, #21
    ldr	r1, =0x03710000
    add	r0, r0, r1
    lsr	r6, r0, #16
    movs	r0, #16
    movs	r1, #2
    bl	InitTextCanvas
    movs	r0, #2
    movs	r1, #2
    movs	r2, #135
    mov	r3, r8
    bl	DrawText
    lsl	r0, r6, #5
    movs	r1, #192
    lsl	r1, r1, #19
    add	r0, r0, r1
    movs	r1, #0
    bl	CopyTextToBg
    add	r4, #1
    cmp	r4, #2
    ble	.L_loop_3
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
