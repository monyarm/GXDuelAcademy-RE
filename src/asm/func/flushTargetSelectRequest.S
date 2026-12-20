.file "flushTargetSelectRequest.S"
.thumb
FlushTargetSelectRequest:
    push	{r4, r5, lr}
    sub	sp, #20
    ldr	r3, =Duelist
    ldr	r0, =0x00005641
    add	r4, r3, r0
    movs	r1, #2
    ldrb	r2, [r4, #0]
    orr	r1, r2
    ldr	r5, =0x00005654
    add	r0, r3, r5
    movs	r2, #0
    strb	r2, [r0, #0]
    add	r5, #1
    add	r0, r3, r5
    strb	r2, [r0, #0]
    movs	r5, #2
    neg	r5, r5
    and	r1, r5
    movs	r0, #9
    neg	r0, r0
    and	r1, r0
    strb	r1, [r4, #0]
    movs	r0, #4
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    ldr	r1, =0x00005640
    add	r0, r3, r1
    ldr	r0, [r0, #0]
    lsl	r0, r0, #14
    lsr	r1, r0, #26
    cmp	r1, #3
    beq	.L_skip
    mov	r0, sp
    strh	r1, [r0, #0]
    add	r0, #2
    ldr	r2, =0x00005644
    add	r1, r3, r2
    movs	r2, #16
    bl	LoadDataInWordChuncks
    ldr	r0, =0x0000F0A1
    mov	r1, sp
    movs	r2, #18
    bl	QueueDuelCommand
    ldr	r1, =UnkRam_02020630
    ldr	r0, =0x00000351
    add	r1, r1, r0
    add	r0, r5, #0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
    movs	r0, #1
    ldrb	r5, [r4, #0]
    orr	r0, r5
    strb	r0, [r4, #0]
.L_skip:
    add	sp, #20
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
