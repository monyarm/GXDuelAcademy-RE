.file "_F_080E87B0.S"
.thumb
F_080E87B0:
    push	{r4, r5, r6, r7, lr}
    ldr	r4, =ScreenWork
    ldrb	r0, [r4, #24]
    cmp	r0, #1
    beq	.L_skip
    cmp	r0, #1
    bgt	.L_skip_2
    cmp	r0, #0
    beq	.L_skip_3
    b	.L_skip_4
    .ltorg
.L_skip_2:
    cmp	r0, #2
    bne	.L_skip_5
    b	.L_skip_6
.L_skip_5:
    b	.L_skip_4
.L_skip_3:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E26A4
    cmp	r0, #0
    beq	.L_skip_7
    bl	F_080E6E10
    ldrb	r0, [r4, #24]
    add	r0, #1
    strb	r0, [r4, #24]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #224
    lsl	r3, r3, #3
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r1, =REG_BG2VOFS
    movs	r2, #128
    lsl	r2, r2, #1
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #4
    movs	r3, #176
    lsl	r3, r3, #1
    add	r0, r3, #0
    strh	r0, [r1, #0]
    movs	r5, #0
    movs	r6, #0
.L_loop:
    ldr	r7, =ScreenWork + 0x1C
    add	r4, r6, r7
    add	r0, r4, #0
    ldr	r1, =ui_title_menu_buttons_layout
    movs	r2, #128
    lsl	r2, r2, #18
    movs	r3, #1
    bl	ObjAnimeInit
    lsl	r1, r5, #16
    lsr	r1, r1, #16
    add	r0, r4, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    movs	r0, #1
    ldrb	r1, [r4, #19]
    orr	r0, r1
    movs	r1, #32
    orr	r0, r1
    strb	r0, [r4, #19]
    add	r6, #20
    add	r5, #1
    cmp	r5, #2
    ble	.L_loop
    add	r0, r7, #0
    sub	r0, #28
    ldrh	r0, [r0, #0]
    cmp	r0, #1
    bne	.L_skip_8
    ldr	r4, =rom_game_code + 0x2
    ldrh	r2, [r4, #0]
    lsr	r0, r2, #8
    movs	r1, #6
    cmp	r0, #74
    bne	.L_skip_9
    movs	r1, #2
.L_skip_9:
    add	r0, r7, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    add	r2, r7, #0
    add	r2, #20
    ldrh	r4, [r4, #0]
    lsr	r0, r4, #8
    movs	r1, #7
    cmp	r0, #74
    bne	.L_skip_10
    movs	r1, #3
.L_skip_10:
    add	r0, r2, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
    b	.L_skip_11
    .ltorg
.L_skip_8:
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    movs	r1, #5
    cmp	r0, #74
    bne	.L_skip_12
    movs	r1, #1
.L_skip_12:
    add	r0, r7, #0
    movs	r2, #1
    bl	ObjAnimeSetAnim
.L_skip_11:
    ldr	r1, =ScreenWork
    movs	r0, #7
    strh	r0, [r1, #10]
    ldrb	r0, [r1, #24]
    add	r0, #1
    strb	r0, [r1, #24]
    movs	r0, #1
    strh	r0, [r1, #8]
.L_skip_7:
    movs	r0, #0
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    ldr	r0, =BaseMemoryAddr
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #27
    lsr	r0, r0, #30
    add	r0, #1
    bl	F_080E271C
    cmp	r0, #0
    beq	.L_skip_7
    movs	r0, #18
    bl	PlayMusic
    ldrb	r0, [r4, #24]
    add	r0, #1
    strb	r0, [r4, #24]
    b	.L_skip_7
    .ltorg
.L_skip_4:
    movs	r0, #1
.L_return:
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
