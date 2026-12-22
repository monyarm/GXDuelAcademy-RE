.file "_F_08096FB0.S"
.thumb
.balign 4
F_08096FB0:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r8
    push	{r7}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r8, r0
    lsl	r1, r1, #16
    lsr	r4, r1, #16
    add	r0, r4, #0
    bl	GetTokenName
    add	r5, r0, #0
    bl	StringLength
    add	r6, r0, #0
    ldr	r0, .L_data_1
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_2
    ldr	r1, .L_data_2
    movs	r0, #1
    ldrb	r1, [r1, #1]
    and	r0, r1
    cmp	r0, #0
    beq	.L_loc_2
    add	r0, r4, #0
    bl	GetTokenNameKana
    add	r5, r0, #0
.L_loc_2:
    movs	r0, #28
    movs	r1, #2
    bl	F_080DEE70
    ldr	r2, .L_data_3
    ldr	r0, .L_data_2
    movs	r1, #7
    ldrb	r0, [r0, #0]
    and	r1, r0
    neg	r1, r1
    lsr	r1, r1, #31
    movs	r0, #2
    neg	r0, r0
    ldrb	r3, [r2, #8]
    and	r0, r3
    orr	r0, r1
    movs	r1, #2
    orr	r0, r1
    strb	r0, [r2, #8]
    ldr	r3, .L_data_4
    lsl	r1, r0, #30
    lsr	r1, r1, #31
    lsl	r1, r1, #2
    lsl	r0, r0, #31
    lsr	r0, r0, #31
    lsl	r0, r0, #3
    add	r1, r1, r0
    add	r1, r1, r3
    ldr	r0, [r1, #0]
    str	r0, [r2, #4]
    cmp	r6, #36
    bgt	.L_loc_4
    ldr	r2, .L_data_5
    mov	r0, r8
    cmp	r0, #0
    bne	.L_loc_3
    add	r2, #5
.L_loc_3:
    movs	r0, #1
    movs	r1, #1
    add	r3, r5, #0
    bl	F_080E03B8
    movs	r0, #1
    movs	r1, #1
    movs	r2, #15
    add	r3, r5, #0
    bl	F_080E03B8
    b	.L_loc_11
    .hword 0x0000
.L_data_1:
    .word rom_game_code + 0x2
.L_data_2:
    .word SaveData
.L_data_3:
    .word TextState
.L_data_4:
    .word font_desc_glyphs
.L_data_5:
    .word 0x00002003
.L_loc_4:
    movs	r6, #1
    movs	r7, #0
.L_loc_5:
    ldr	r0, .L_data_6
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_loc_7
    ldrb	r1, [r5, #0]
    lsl	r4, r1, #8
    ldrb	r3, [r5, #1]
    orr	r4, r3
    ldr	r3, .L_data_7
    mov	r0, r8
    cmp	r0, #0
    bne	.L_loc_6
    add	r3, #5
.L_loc_6:
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    bl	F_080DFB34
    add	r0, r4, #0
    add	r1, r6, #0
    movs	r2, #1
    ldr	r3, .L_data_8
    bl	F_080DFB34
    add	r6, #12
    add	r5, #1
    add	r7, #1
    b	.L_loc_10
    .hword 0x0000
.L_data_6:
    .word rom_game_code + 0x2
.L_data_7:
    .word 0x00002C03
.L_data_8:
    .word 0x00000C0F
.L_loc_7:
    ldrb	r1, [r5, #0]
    cmp	r1, #32
    beq	.L_loc_9
    ldrb	r0, [r5, #0]
    ldr	r3, .L_data_9
    mov	r1, r8
    cmp	r1, #0
    bne	.L_loc_8
    add	r3, #5
.L_loc_8:
    add	r1, r6, #0
    movs	r2, #1
    bl	F_080DFB58
    ldrb	r0, [r5, #0]
    add	r1, r6, #0
    movs	r2, #1
    ldr	r3, .L_data_10
    bl	F_080DFB58
.L_loc_9:
    add	r6, #6
.L_loc_10:
    add	r5, #1
    add	r7, #1
    cmp	r7, #35
    ble	.L_loc_5
.L_loc_11:
    ldr	r0, .L_data_11
    movs	r1, #0
    bl	F_080E0EA4
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000
.L_data_9:
    .word 0x00002C03
.L_data_10:
    .word 0x00000C0F
.L_data_11:
    .word 0x06012800
