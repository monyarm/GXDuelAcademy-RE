.file "_F_080D92B4.S"
.thumb
.balign 4
F_080D92B4:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #2
    cmp	r0, #9
    bhi	.L_loc_11
    lsl	r0, r0, #2
    ldr	r1, .L_data_1
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .hword 0x0000
.L_data_1:
    .word .L_data_2
.L_data_2:
    .word .L_loc_2
    .word .L_loc_11
    .word .L_loc_3
    .word .L_loc_11
    .word .L_loc_11
    .word .L_loc_11
    .word .L_loc_4
    .word .L_loc_6
    .word .L_loc_7
    .word .L_loc_8
.L_loc_2:
    bl	ShopGreetings
    b	.L_loc_11
.L_loc_3:
    bl	ShopService
    movs	r0, #1
    b	.L_loc_12
.L_loc_4:
    ldr	r0, .L_data_3
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, .L_data_4
    cmp	r1, #0
    beq	.L_loc_5
    add	r0, #16
.L_loc_5:
    movs	r1, #0
    b	.L_loc_10
.L_data_3:
    .word ShopState
.L_data_4:
    .word text_508
.L_loc_6:
    ldr	r1, .L_data_5
    add	r0, r1, #0
    add	r0, #112
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #25
    lsr	r0, r0, #26
    add	r1, #216
    ldrb	r1, [r1, #0]
    lsl	r1, r1, #31
    lsr	r1, r1, #31
    bl	ShopShowPacks
    movs	r1, #0
    movs	r2, #1
    bl	ShopDialogueShow
    b	.L_loc_11
    .hword 0x0000   @ pad
.L_data_5:
    .word ShopState
.L_loc_7:
    ldr	r0, .L_data_6
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, .L_data_7
    cmp	r1, #0
    beq	.L_loc_9
    add	r0, #20
    b	.L_loc_9
.L_data_6:
    .word ShopState
.L_data_7:
    .word text_504
.L_loc_8:
    ldr	r0, .L_data_8
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, .L_data_9
    cmp	r1, #0
    beq	.L_loc_9
    add	r0, #22
.L_loc_9:
    movs	r1, #1
.L_loc_10:
    movs	r2, #0
    bl	ShopDialogueShow
    movs	r0, #1
    b	.L_loc_12
    .hword 0x0000
.L_data_8:
    .word ShopState
.L_data_9:
    .word text_510
.L_loc_11:
    movs	r0, #0
.L_loc_12:
    pop	{r1}
    bx	r1
    .hword 0x0000
