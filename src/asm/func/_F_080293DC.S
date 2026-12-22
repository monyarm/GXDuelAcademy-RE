.ifdef REGION_JP
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .word UnkRam_02020630
.endif
.file "_F_080293DC.S"
.thumb
F_080293DC:
    push	{lr}
    ldr	r0, =UnkRam_02020630
    ldr	r1, =0x000005E4
    bl	FastClearMemory
    ldr	r0, =UnkRam_02020C90
    ldr	r1, =DispatchDuelCommands+1
    movs	r2, #0
    bl	F_080DC3C4
.ifndef REGION_JP
    ldr	r1, =Duelist
    ldr	r0, =0x00005630
    add	r1, r1, r0
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.endif
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r2, [r1, #0]
    orr	r0, r2
    strb	r0, [r1, #0]
    pop	{r0}
    bx	r0
    .ltorg
