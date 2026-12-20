.file "isMonsterInDefensePosition.S"
.thumb
IsMonsterInDefensePosition:
    push	{lr}
    add	r2, r1, #0
    movs	r1, #0
    bl	GetCardLocationAtSlot
    lsl	r0, r0, #24
    lsr	r2, r0, #24
    cmp	r2, #255
    beq	.L_skip
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r2
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r2
    lsl	r0, r0, #24
    lsr	r0, r0, #31
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    add	r1, #51
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #26
    lsr	r0, r0, #31
    b	.L_return
    .ltorg
.L_skip:
    movs	r0, #0
.L_return:
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
