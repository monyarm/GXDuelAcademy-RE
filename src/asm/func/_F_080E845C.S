.file "_F_080E845C.S"
.thumb
F_080E845C:
    push	{lr}
    ldr	r0, =ScreenWork
    ldrh	r1, [r0, #0]
    cmp	r1, #1
    bne	.L_skip
    ldrh	r0, [r0, #2]
    cmp	r0, #0
    beq	.L_skip_2
    cmp	r0, #1
    beq	.L_skip_3
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    ldr	r0, =0x00780020
    movs	r1, #1
    bl	F_080E841C
    ldr	r0, =0x00780098
    movs	r1, #0
    bl	F_080E843C
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x00780020
    movs	r1, #0
    bl	F_080E841C
    ldr	r0, =0x00780098
    movs	r1, #1
    bl	F_080E843C
    b	.L_return
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    ldr	r0, =0x0078005C
    movs	r1, #1
    bl	F_080E841C
.L_return:
    pop	{r0}
    bx	r0
    .ltorg
