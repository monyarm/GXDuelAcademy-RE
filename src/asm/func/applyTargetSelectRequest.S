.file "applyTargetSelectRequest.S"
.thumb
ApplyTargetSelectRequest:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    add	r7, r2, #0
    add	r5, r3, #0
    cmp	r5, #8
    ble	.L_skip
    movs	r5, #8
.L_skip:
    ldr	r0, =Duelist
    ldr	r1, =0x00005641
    add	r3, r0, r1
    movs	r1, #1
    and	r4, r1
    lsl	r2, r4, #2
    movs	r1, #5
    neg	r1, r1
    ldrb	r4, [r3, #0]
    and	r1, r4
    orr	r1, r2
    strb	r1, [r3, #0]
    ldr	r1, =0x00005640
    add	r4, r0, r1
    lsl	r1, r6, #16
    lsr	r1, r1, #16
    movs	r2, #63
    and	r1, r2
    lsl	r1, r1, #12
    ldr	r2, [r4, #0]
    ldr	r3, =0xFFFC0FFF
    and	r2, r3
    orr	r2, r1
    str	r2, [r4, #0]
    ldr	r4, =0x00005644
    add	r0, r0, r4
    lsl	r2, r5, #1
    add	r1, r7, #0
    bl	LoadDataInWordChuncks
    bl	FlushTargetSelectRequest
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
