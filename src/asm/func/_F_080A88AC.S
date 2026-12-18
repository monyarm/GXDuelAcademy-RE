.file "_F_080A88AC.S"
.thumb
F_080A88AC:
    push	{r4, lr}
    ldr	r4, =ScreenWork
    add	r0, r4, #0
    movs	r1, #84
    bl	FastClearMemory
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldr	r0, =0xFFFFF87F
    ldrh	r1, [r4, #0]
    and	r0, r1
    strh	r0, [r4, #0]
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
    movs	r1, #1
    orr	r0, r1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #16
    neg	r0, r0
    ldrb	r1, [r4, #2]
    and	r0, r1
.L_skip_2:
    strb	r0, [r4, #2]
    bl	F_080AA43C
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
