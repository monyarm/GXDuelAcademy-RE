.file "requestTargetSelectEquippedMonster.S"
.thumb
RequestTargetSelectEquippedMonster:
    push	{r4, r5, lr}
    ldr	r3, =Duelist
    ldr	r2, =0x00005641
    add	r4, r3, r2
    movs	r2, #1
    and	r0, r2
    lsl	r0, r0, #2
    movs	r2, #5
    neg	r2, r2
    ldrb	r5, [r4, #0]
    and	r2, r5
    orr	r2, r0
    strb	r2, [r4, #0]
    ldr	r0, =0x00005640
    add	r4, r3, r0
    ldr	r0, [r4, #0]
    ldr	r2, =0xFFFC0FFF
    and	r0, r2
    movs	r2, #160
    lsl	r2, r2, #9
    orr	r0, r2
    str	r0, [r4, #0]
    ldr	r2, =0x00005644
    add	r3, r3, r2
    strh	r1, [r3, #0]
    bl	FlushTargetSelectRequest
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
