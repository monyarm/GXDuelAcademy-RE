.file "_F_080D92B4.S"
.thumb
F_080D92B4:
    push	{lr}
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    sub	r0, #2
    cmp	r0, #9
    bhi	.L_case_2
    lsl	r0, r0, #2
    ldr	r1, =.L_jumptable
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    mov	pc, r0
    .ltorg
.L_jumptable:
    .word .L_case
    .word .L_case_2
    .word .L_case_3
    .word .L_case_2
    .word .L_case_2
    .word .L_case_2
    .word .L_case_4
    .word .L_case_5
    .word .L_case_6
    .word .L_case_7
.L_case:
    bl	ShopGreetings
    b	.L_case_2
.L_case_3:
    bl	ShopService
    movs	r0, #1
    b	.L_return
.L_case_4:
    ldr	r0, =ShopState
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =str_dorothy_do_not_want_it
    cmp	r1, #0
    beq	.L_skip
.ifdef REGION_JP
    add	r0, #16
.else
    add	r0, #20
.endif
.L_skip:
    movs	r1, #0
    b	.L_skip_2
    .ltorg
.L_case_5:
    ldr	r1, =ShopState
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
    b	.L_case_2
    .ltorg
.L_case_6:
    ldr	r0, =ShopState
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =str_dorothy_is_this_okay
    cmp	r1, #0
    beq	.L_skip_3
.ifdef REGION_JP
    add	r0, #20
.else
    add	r0, #14
.endif
    b	.L_skip_3
    .ltorg
.L_case_7:
    ldr	r0, =ShopState
    add	r0, #216
    movs	r1, #1
    ldrb	r0, [r0, #0]
    and	r1, r0
    ldr	r0, =str_dorothy_anything_else
    cmp	r1, #0
    beq	.L_skip_3
.ifdef REGION_JP
    add	r0, #22
.else
    add	r0, #26
.endif
.L_skip_3:
    movs	r1, #1
.L_skip_2:
    movs	r2, #0
    bl	ShopDialogueShow
    movs	r0, #1
    b	.L_return
    .ltorg
.L_case_2:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
