.file "updateCardDetailScreen.S"
.thumb
UpdateCardDetailScreen:
    push	{r4, lr}
    ldr	r2, =SysState
    movs	r0, #164
    lsl	r0, r0, #1
    add	r1, r2, r0
    movs	r0, #3
    ldrh	r1, [r1, #0]
    and	r0, r1
    mov	ip, r2
    cmp	r0, #0
    beq	.L_skip
    movs	r0, #2
    bl	PlaySfx
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip:
    ldr	r0, =CardDetailScreen
    ldrh	r1, [r0, #6]
    add	r4, r0, #0
    cmp	r1, #0
    beq	.L_skip_2
    sub	r0, r1, #1
    strh	r0, [r4, #6]
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_2
    movs	r0, #1
    b	.L_return
    .ltorg
.L_skip_2:
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #128
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_3
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #129
    ldr	r2, [r4, #28]
    add	r0, r2, r0
    ldr	r3, [r4, #32]
    cmp	r0, r3
    bge	.L_skip_4
    add	r0, r2, #1
    lsr	r1, r1, #30
    add	r0, r0, r1
    b	.L_skip_5
    .ltorg
.L_skip_4:
    add	r0, r2, #0
    add	r0, #128
    cmp	r0, r3
    bge	.L_skip_3
    add	r0, r2, #1
.L_skip_5:
    str	r0, [r4, #28]
.L_skip_3:
    movs	r1, #163
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #64
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_6
    ldr	r0, =SaveData
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #27
    lsr	r0, r1, #30
    add	r0, #1
    ldr	r2, [r4, #28]
    cmp	r2, r0
    ble	.L_skip_7
    sub	r0, r2, #1
    lsr	r1, r1, #30
    sub	r0, r0, r1
    b	.L_skip_8
    .ltorg
.L_skip_7:
    cmp	r2, #0
    ble	.L_skip_6
    sub	r0, r2, #1
.L_skip_8:
    str	r0, [r4, #28]
.L_skip_6:
    movs	r1, #164
    lsl	r1, r1, #1
    add	r1, ip
    movs	r0, #4
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_9
.ifdef REGION_JP
    ldr	r1, =SaveData
    movs	r0, #7
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
.else
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
.endif
    bne	.L_skip_9
    ldrb	r2, [r4, #0]
    lsl	r0, r2, #31
    lsr	r0, r0, #31
    movs	r1, #1
    bic	r1, r0
    movs	r0, #2
    neg	r0, r0
    and	r0, r2
    orr	r0, r1
    strb	r0, [r4, #0]
    bl	DrawCardDetailName
.L_skip_9:
    movs	r0, #0
.L_return:
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
