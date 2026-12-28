.file "sendPlayerRemovedZone.S"
.thumb
SendPlayerRemovedZone:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    mov	r8, r0
    ldr	r1, =SysState
    movs	r0, #130
    lsl	r0, r0, #2
    add	r1, r1, r0
    movs	r0, #8
    ldrb	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_return
    ldr	r1, =DuelEngine
    mov	r9, r1
    movs	r4, #129
    lsl	r4, r4, #2
    add	r4, r9
    ldr	r0, =0x0000F026
    strh	r0, [r4, #0]
    ldr	r3, =Duelist
    ldr	r0, =DUELIST_SIZE
    mov	r2, r8
    mul	r2, r0
    mov	sl, r2
    add	r5, r2, r3
    ldrb	r6, [r5, #31]
    lsr	r0, r6, #3
    add	r7, r5, #0
    add	r7, #32
    movs	r2, #3
    add	r1, r2, #0
    ldrb	r6, [r7, #0]
    and	r1, r6
    lsl	r1, r1, #5
    orr	r1, r0
    mov	r6, r8
    lsl	r0, r6, #24
    lsr	r0, r0, #16
    orr	r1, r0
    ldr	r0, =DuelEngine_packet + DuelPacket_arg
    add	r0, r9
    strh	r1, [r0, #0]
    movs	r6, #0
    ldrb	r1, [r5, #31]
    lsr	r0, r1, #3
    ldrb	r1, [r7, #0]
    and	r2, r1
    lsl	r2, r2, #5
    orr	r2, r0
    cmp	r6, r2
    bge	.L_skip
    mov	ip, r5
    add	r5, r7, #0
    movs	r4, #130
    lsl	r4, r4, #2
    add	r4, r9
    add	r2, r3, #0
    ldr	r1, =Duelist_removed
    add	r0, r2, r1
    movs	r7, #128
    mov	r2, sl
    add	r3, r2, r0
.L_loop:
    ldrb	r1, [r3, #0]
    movs	r2, #127
    and	r2, r1
    movs	r0, #128
    and	r1, r0
    add	r0, r7, #0
    bic	r0, r1
    orr	r2, r0
    strh	r2, [r4, #0]
    add	r4, #2
    add	r3, #1
    add	r6, #1
    mov	r0, ip
    ldrb	r0, [r0, #31]
    lsr	r1, r0, #3
    movs	r0, #3
    ldrb	r2, [r5, #0]
    and	r0, r2
    lsl	r0, r0, #5
    orr	r0, r1
    cmp	r6, r0
    blt	.L_loop
.L_skip:
    ldr	r0, =DUELIST_SIZE
    mov	r6, r8
    mul	r6, r0
    add	r0, r6, #0
    ldr	r1, =Duelist
    add	r0, r0, r1
    ldrb	r6, [r0, #31]
    lsr	r2, r6, #3
    add	r0, #32
    movs	r1, #3
    ldrb	r0, [r0, #0]
    and	r1, r0
    lsl	r1, r1, #5
    orr	r1, r2
    add	r1, #2
    lsl	r1, r1, #1
    ldr	r0, =DuelEngine + DuelEngine_packet
    bl	EnqueueDuelPacket
    ldr	r0, =DuelEngine + DuelEngine_packet
    movs	r2, #165
    lsl	r2, r2, #1
    add	r1, r0, r2
    movs	r0, #3
    neg	r0, r0
    ldrb	r6, [r1, #0]
    and	r0, r6
    strb	r0, [r1, #0]
.L_return:
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r0}
    bx	r0
    .ltorg
