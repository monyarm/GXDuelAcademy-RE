.file "_F_080CCC80.S"
.thumb
F_080CCC80:
    push	{r4, r5, lr}
    ldr	r4, =BaseMemoryAddr
    ldr	r1, =WeekDay - BaseMemoryAddr
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    movs	r1, #7
    bl	__umodsi3
    cmp	r0, #6
    beq	.L_skip_37
    cmp	r0, #0
    bne	.L_skip_38
.L_skip_37:
    movs	r5, #0
    b	.L_skip_39
    .ltorg
.L_skip_38:
    movs	r5, #1
.L_skip_39:
    ldr	r0, =UnkRam_03001800
    ldr	r1, [r0, #0]
    ldr	r0, =F_0809FE48+1
    cmp	r1, r0
    beq	.L_skip_40
    ldr	r0, =0x0000384C
    add	r1, r4, r0
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip_40
    movs	r0, #2
    bl	GetFlag
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #1
    bne	.L_skip_41
.L_skip_40:
    add	r0, r5, #0
    bl	F_080E6DAC
.L_skip_41:
    movs	r0, #1
    pop	{r4, r5}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
