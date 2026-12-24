.file "drawPdaMenu.S"
.thumb
DrawPdaMenu:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    ldr	r4, =PdaScreen
    movs	r0, #96
    ldrb	r1, [r4, #1]
    and	r0, r1
    cmp	r0, #96
    bne	.L_skip
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    cmp	r0, #32
    beq	.L_skip_2
    movs	r0, #15
    bl	SlidePda
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    mov	r9, r0
    ldr	r0, [r4, #0]
    lsl	r0, r0, #11
    lsr	r0, r0, #26
    cmp	r0, #14
    bls	.L_skip_3
    b	.L_skip_4
.L_skip_2:
    movs	r0, #1
    mov	r9, r0
    ldr	r0, [r4, #0]
    ldr	r1, =~PdaScreen_slide_distance_MASK
    and	r0, r1
    str	r0, [r4, #0]
.L_skip_3:
    ldr	r2, =PdaScreen
    ldr	r0, [r2, #0]
    movs	r1, #252
    lsl	r1, r1, #13
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_5
    movs	r7, #0
    ldr	r1, =pda_menu_positions
    mov	r8, r1
    add	r4, r2, #0
.L_loop:
    ldr	r1, =pda_menu_order
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    lsl	r2, r3, #1
    ldr	r1, [r4, #0]
    lsl	r1, r1, #11
    lsr	r0, r1, #26
    lsl	r0, r0, #4
    add	r0, r2, r0
    add	r0, r8
    ldrb	r5, [r0, #0]
    add	r5, #121
    lsr	r1, r1, #26
    lsl	r1, r1, #4
    add	r2, r2, r1
    add	r2, r8
    ldrh	r2, [r2, #0]
    lsr	r0, r2, #8
    add	r6, r0, #0
    add	r6, #100
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    cmp	r3, #7
    bne	.L_skip_6
    lsl	r0, r6, #16
    orr	r5, r0
    add	r0, r5, #0
    movs	r1, #128
    ldr	r2, =0x00009398
    bl	AddOamEntry
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_6:
    add	r1, r3, #0
    asr	r1, r1, #2
    lsl	r0, r1, #2
    sub	r0, r3, r0
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    movs	r0, #208
    lsl	r0, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =pda_menu_palettes
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    add	r0, r5, #0
    add	r1, r6, #0
    bl	Draw24x24Picture
    lsl	r0, r6, #16
    orr	r5, r0
    add	r0, r5, #0
    movs	r1, #128
    ldr	r2, =0x0000F38C
    bl	AddOamEntry
.L_skip_7:
    add	r7, #1
    cmp	r7, #7
    ble	.L_loop
    b	.L_skip_4
    .ltorg
.L_skip_5:
    ldrh	r2, [r2, #0]
    lsl	r1, r2, #22
    ldr	r2, =pda_menu_positions
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    add	r5, #120
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #8
    add	r6, r0, #0
    add	r6, #99
    lsl	r0, r6, #16
    orr	r5, r0
    ldr	r2, =0x0000E394
    add	r0, r5, #0
    movs	r1, #128
    bl	AddOamEntry
    movs	r7, #0
.L_loop_2:
    ldr	r1, =pda_menu_order
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    ldr	r1, =pda_menu_positions
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r5, #121
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    add	r6, r0, #0
    add	r6, #100
    ldr	r1, =PdaScreen
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_8
    cmp	r3, #7
    bne	.L_skip_8
    lsl	r0, r6, #16
    orr	r5, r0
    add	r0, r5, #0
    movs	r1, #128
    ldr	r2, =0x00009398
    bl	AddOamEntry
    b	.L_skip_9
    .ltorg
.L_skip_8:
    add	r1, r3, #0
    asr	r1, r1, #2
    lsl	r0, r1, #2
    sub	r0, r3, r0
    lsl	r2, r0, #1
    add	r2, r2, r0
    lsl	r0, r1, #1
    add	r0, r0, r1
    lsl	r0, r0, #5
    add	r2, r2, r0
    movs	r1, #208
    lsl	r1, r1, #2
    add	r2, r2, r1
    lsl	r2, r2, #16
    lsr	r2, r2, #16
    ldr	r1, =pda_menu_palettes
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    add	r0, r5, #0
    add	r1, r6, #0
    bl	Draw24x24Picture
.L_skip_9:
    add	r7, #1
    cmp	r7, #7
    ble	.L_loop_2
    ldr	r4, =PdaScreen
    ldrh	r0, [r4, #0]
    lsl	r1, r0, #22
    ldr	r2, =pda_menu_positions
    lsr	r0, r1, #24
    lsl	r0, r0, #1
    add	r0, r0, r2
    ldrb	r5, [r0, #0]
    add	r5, #121
    lsr	r1, r1, #24
    lsl	r1, r1, #1
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsr	r0, r1, #8
    add	r6, r0, #0
    add	r6, #100
    lsl	r0, r6, #16
    orr	r5, r0
    ldr	r2, =0x0000F390
    add	r0, r5, #0
    movs	r1, #128
    bl	AddOamEntry
    movs	r7, #0
.L_loop_3:
    ldr	r1, =pda_menu_order
    lsl	r0, r7, #1
    add	r0, r0, r1
    ldrh	r3, [r0, #0]
    ldr	r1, =pda_menu_positions
    lsl	r0, r3, #1
    add	r0, r0, r1
    ldrb	r5, [r0, #0]
    add	r5, #121
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    add	r6, r0, #0
    add	r6, #100
    movs	r0, #1
    ldrb	r1, [r4, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_10
    cmp	r3, #7
    beq	.L_skip_11
.L_skip_10:
    ldrh	r1, [r4, #0]
    lsl	r0, r1, #22
    lsr	r0, r0, #24
    cmp	r0, r3
    beq	.L_skip_11
    lsl	r0, r6, #16
    orr	r5, r0
    add	r0, r5, #0
    movs	r1, #128
    ldr	r2, =0x0000F38C
    bl	AddOamEntry
.L_skip_11:
    add	r7, #1
    cmp	r7, #7
    ble	.L_loop_3
.L_skip_4:
    mov	r0, r9
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .ltorg
