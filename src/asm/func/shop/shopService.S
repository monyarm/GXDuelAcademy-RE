.file "shopService.S"
.thumb
ShopService:
    push	{r4, lr}
    bl	CountPacksOnSale
    cmp	r0, #0
    bne	.L_skip
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, =str_dorothy_sold_out
    cmp	r0, #0
    beq	.L_skip_2
.ifdef REGION_JP
    add	r1, #34
.else
    add	r1, #30
.endif
.L_skip_2:
    add	r0, r1, #0
    movs	r1, #2
    movs	r2, #0
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #226
    movs	r0, #12
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r4, =ShopState
    add	r1, r4, #0
    add	r1, #216
    movs	r0, #1
    ldrb	r1, [r1, #0]
    and	r0, r1
    ldr	r1, =str_dorothy_anything_catch_your_eye
    cmp	r0, #0
    beq	.L_skip_4
.ifdef REGION_JP
    add	r1, #22
.else
    add	r1, #26
.endif
.L_skip_4:
    add	r0, r1, #0
    movs	r1, #0
    movs	r2, #0
    bl	ShopDialogueShow
    add	r1, r4, #0
    add	r1, #226
    movs	r0, #4
.L_skip_3:
    strb	r0, [r1, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
