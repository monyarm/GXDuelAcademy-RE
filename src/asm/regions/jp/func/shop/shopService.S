.file "shopService.S"
.thumb
.balign 4
ShopService:
    push	{r4, lr}
    bl	F_080D8570
    cmp	r0, #0
    bne	.L_loc_3
    ldr	r4, .L_data_1
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, .L_data_2
    cmp	r0, #0
    beq	.L_loc_2
    add	r1, #34
.L_loc_2:
    add	r0, r1, #0
    movs	r1, #2
    movs	r2, #0
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #226
    movs	r0, #12
    b	.L_loc_5
.L_data_1:
    .word ShopState
.L_data_2:
    .word text_512
.L_loc_3:
    ldr	r4, .L_data_3
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, .L_data_4
    cmp	r0, #0
    beq	.L_loc_4
    add	r1, #22
.L_loc_4:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #226
    movs	r0, #4
.L_loc_5:
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
.L_data_3:
    .word ShopState
.L_data_4:
    .word text_502
