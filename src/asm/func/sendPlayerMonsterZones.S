.file "sendPlayerMonsterZones.S"
.thumb
SendPlayerMonsterZones:
    push	{r4, r5, r6, r7, lr}
    mov	r7, r9
    mov	r6, r8
    push	{r6, r7}
    add	r6, r0, #0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    mov	r9, r0
    add	r1, r9
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r7, =UnkRam_02020630
    movs	r1, #129
    lsl	r1, r1, #2
    add	r3, r7, r1
    ldr	r0, =0x0000F021
    strh	r0, [r3, #0]
    ldr	r2, =Duelist
    ldr	r0, =DUELIST_SIZE
    mul	r0, r6
    add	r5, r0, r2
    ldrb	r4, [r5, #27]
    lsl	r1, r4, #25
    lsr	r1, r1, #25
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    orr	r1, r0
    ldr	r4, =0x00000206
    add	r0, r7, r4
    strh	r1, [r0, #0]
    ldrb	r1, [r5, #27]
    lsl	r0, r1, #25
    movs	r4, #0
    mov	ip, r2
    mov	r8, r3
    cmp	r0, #0
    beq	.L_skip
    add	r2, r5, #0
    add	r1, r2, #0
    mov	r5, r9
    add	r3, r7, r5
.L_loop:
    ldrh	r5, [r1, #36]
    lsl	r0, r5, #17
    lsr	r0, r0, #17
    strh	r0, [r3, #0]
    add	r1, #80
    add	r3, #2
    add	r4, #1
    ldrb	r5, [r2, #27]
    lsl	r0, r5, #25
    lsr	r0, r0, #25
    cmp	r4, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =DUELIST_SIZE
    mul	r0, r6
    add	r0, ip
    ldrb	r0, [r0, #27]
    lsl	r1, r0, #25
    lsr	r1, r1, #24
    add	r1, #4
    mov	r0, r8
    bl	EnqueueDuelPacket
    ldr	r1, =0x00000149
    add	r1, r8
    movs	r0, #17
    neg	r0, r0
    ldrb	r2, [r1, #0]
    and	r0, r2
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4}
    mov	r8, r3
    mov	r9, r4
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
