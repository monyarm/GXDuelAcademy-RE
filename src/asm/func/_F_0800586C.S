.file "_F_0800586C.S"
.thumb
F_0800586C:
    push	{lr}
    ldr	r1, =SysState
    ldr	r2, =0x0000022A
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #22
    lsr	r0, r0, #24
    cmp	r0, #0
    beq	.L_skip
    cmp	r0, #10
    beq	.L_skip_2
    bl	F_08009EB0
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r2, =SysState_duel
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    cmp	r0, #DUEL_TITAN_SHADOW_DUEL
    bne	.L_skip_4
    ldr	r0, =Duelist
    ldr	r2, =0x0000562F
    add	r0, r0, r2
    ldrb	r0, [r0, #0]
    lsr	r0, r0, #5
    cmp	r0, #2
    bne	.L_skip_4
    movs	r2, #131
    lsl	r2, r2, #2
    add	r0, r1, r2
    ldrh	r0, [r0, #0]
    movs	r1, #1
    bl	RemoveCardFromTrunk
.L_skip_4:
    bl	F_08005604
    lsl	r0, r0, #16
    cmp	r0, #0
    bne	.L_skip_5
    ldr	r2, =SysState
    ldr	r0, =0x0000022A
    add	r2, r2, r0
    ldrh	r3, [r2, #0]
    lsl	r1, r3, #22
    lsr	r1, r1, #24
    add	r1, #1
    movs	r0, #255
    and	r1, r0
    lsl	r1, r1, #2
    ldr	r0, =0xFFFFFC03
    and	r0, r3
    orr	r0, r1
    strh	r0, [r2, #0]
    bl	F_08009EB0
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_5:
    ldr	r2, =SysState
    ldr	r0, =0x0000022A
    add	r2, r2, r0
    ldr	r0, =0xFFFFFC03
    ldrh	r1, [r2, #0]
    and	r0, r1
    movs	r1, #40
    orr	r0, r1
    strh	r0, [r2, #0]
.L_skip_2:
    bl	F_0800BC70
.L_skip_3:
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
