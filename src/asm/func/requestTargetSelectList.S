.file "requestTargetSelectList.S"
.thumb
RequestTargetSelectList:
    push	{r4, r5, r6, r7, lr}
    add	r4, r0, #0
    add	r6, r1, #0
    add	r5, r2, #0
    cmp	r5, #14
    ble	.L_skip
    movs	r5, #14
.L_skip:
    add	r0, r5, #1
    lsr	r1, r0, #31
    add	r0, r0, r1
    asr	r0, r0, #1
    mov	ip, r0
    ldr	r2, =Duelist
    ldr	r0, =0x00005641
    add	r3, r2, r0
    movs	r0, #1
    and	r4, r0
    lsl	r1, r4, #2
    movs	r0, #5
    neg	r0, r0
    ldrb	r4, [r3, #0]
    and	r0, r4
    orr	r0, r1
    strb	r0, [r3, #0]
    ldr	r0, =0x00005640
    add	r3, r2, r0
    ldr	r0, [r3, #0]
    ldr	r1, =0xFFFC0FFF
    and	r0, r1
    movs	r1, #144
    lsl	r1, r1, #9
    orr	r0, r1
    str	r0, [r3, #0]
    ldr	r4, =0x00005644
    add	r2, r2, r4
    strh	r5, [r2, #0]
    movs	r3, #0
    cmp	r3, ip
    bge	.L_skip_2
    add	r7, r2, #0
.L_loop:
    lsl	r0, r3, #1
    add	r4, r0, #1
    cmp	r4, r5
    bge	.L_skip_3
    add	r3, #1
    lsl	r1, r3, #1
    add	r1, r1, r7
    add	r2, r6, r0
    add	r0, r6, r4
    ldrb	r0, [r0, #0]
    lsl	r0, r0, #8
    b	.L_skip_4
    .ltorg
.L_skip_3:
    add	r3, #1
    lsl	r1, r3, #1
    add	r1, r1, r7
    add	r2, r6, r0
    movs	r4, #255
    lsl	r4, r4, #8
    add	r0, r4, #0
.L_skip_4:
    ldrb	r2, [r2, #0]
    orr	r0, r2
    strh	r0, [r1, #0]
    cmp	r3, ip
    blt	.L_loop
.L_skip_2:
    bl	FlushTargetSelectRequest
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary
