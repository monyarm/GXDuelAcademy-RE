.file "_F_080E19A0.S"
.thumb
F_080E19A0:
    push	{r4, r5, r6, lr}
    ldr	r5, =SysState + SysState_vblank_flags
    ldr	r0, =0xFFFFFEBC
    add	r6, r5, r0
.L_loop_2:
    ldrh	r1, [r5, #0]
    ldr	r2, =0x0000FFFE
    add	r0, r2, #0
    and	r1, r0
    ldrh	r0, [r5, #0]
    strh	r1, [r5, #0]
    ldrh	r1, [r5, #0]
    movs	r0, #1
    and	r0, r1
    cmp	r0, #0
    bne	.L_skip
    ldr	r2, =SysState + SysState_vblank_flags
    movs	r3, #1
.L_loop:
    ldrh	r1, [r2, #0]
    add	r0, r3, #0
    and	r0, r1
    cmp	r0, #0
    beq	.L_loop
.L_skip:
    add	r4, r6, #0
    movs	r0, #253
    lsl	r0, r0, #1
    add	r1, r4, r0
    ldrh	r0, [r1, #0]
    add	r0, #1
    strh	r0, [r1, #0]
    bl	F_080E1984
    movs	r1, #246
    lsl	r1, r1, #1
    add	r0, r4, r1
    ldr	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_2
    bl	CallFunctionBxR0
.L_skip_2:
    movs	r2, #240
    lsl	r2, r2, #1
    add	r1, r6, r2
    ldr	r0, [r1, #0]
    cmp	r0, #0
    bne	.L_skip_3
    ldr	r0, =RunDay+1
    str	r0, [r1, #0]
.L_skip_3:
    ldr	r0, [r1, #0]
    bl	CallFunctionBxR0
    lsl	r0, r0, #16
    cmp	r0, #0
    beq	.L_loop_2
    ldr	r0, =RunDay+1
    bl	StartScreen
    b	.L_loop_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
