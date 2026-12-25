.file "receiveLinkRecord.S"
.thumb
ReceiveLinkRecord:
    push	{r4, r5, r6, r7, lr}
    mov	r7, sl
    mov	r6, r9
    mov	r5, r8
    push	{r5, r6, r7}
    sub	sp, #8
    str	r0, [sp, #0]
    str	r1, [sp, #4]
    cmp	r0, #1
    ble	.L_skip
    b	.L_skip_2
.L_skip:
    ldr	r4, =LinkState + LinkState_packets
    add	r0, r4, #0
    bl	UpdateLink
    sub	r3, r4, #6
    movs	r2, #0
    strh	r2, [r3, #0]
    sub	r7, r4, #4
    strh	r2, [r7, #0]
    sub	r1, r4, #2
    movs	r0, #15
    ldrh	r1, [r1, #0]
    and	r0, r1
    cmp	r0, #3
    beq	.L_skip_3
    b	.L_skip_2
.L_skip_3:
    add	r0, r4, #0
    sub	r0, #26
    str	r2, [r0, #0]
    ldr	r1, =0xFFFFFBCA
    add	r1, r1, r4
    mov	r8, r1
    mov	r6, r8
    add	r5, r3, #0
.L_loop:
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #4
    ldr	r2, =0x00000436
    add	r2, r2, r6
    mov	sl, r2
    add	r0, sl
    ldrh	r3, [r0, #0]
    movs	r4, #240
    lsl	r4, r4, #8
    add	r0, r4, #0
    add	r2, r0, #0
    and	r2, r3
    movs	r0, #128
    lsl	r0, r0, #5
    cmp	r2, r0
    beq	.L_skip_4
    movs	r0, #192
    lsl	r0, r0, #6
    cmp	r2, r0
    bne	.L_skip_4
    lsl	r1, r1, #1
    movs	r7, #131
    lsl	r7, r7, #3
    add	r7, r7, r6
    mov	r8, r7
    add	r1, r8
    ldr	r2, =0x000001FF
    add	r0, r2, #0
    and	r0, r3
    strh	r0, [r1, #0]
    ldrh	r3, [r5, #0]
    lsl	r0, r3, #4
    movs	r4, #135
    lsl	r4, r4, #3
    add	r1, r6, r4
    add	r0, r0, r1
    ldr	r7, =0x0000033A
    add	r7, r7, r6
    mov	r9, r7
    add	r3, r9
    ldrb	r2, [r3, #0]
    add	r1, r2, #1
    strb	r1, [r3, #0]
    lsl	r2, r2, #24
    lsr	r2, r2, #24
    lsl	r1, r2, #2
    add	r1, r1, r2
    lsl	r1, r1, #4
    add	r1, r1, r2
    lsl	r1, r1, #2
    ldrh	r3, [r5, #0]
    movs	r4, #162
    add	r2, r3, #0
    mul	r2, r4
    add	r4, r6, #0
    add	r4, #172
    add	r2, r2, r4
    add	r1, r1, r2
    lsl	r3, r3, #1
    ldr	r7, =LinkState + LinkState_packet_index
    add	r3, r3, r7
    ldrh	r7, [r3, #0]
    lsl	r2, r7, #1
    add	r3, r7, #0
    add	r2, r2, r3
    lsl	r2, r2, #2
    add	r1, r1, r2
    movs	r2, #7
    bl	CpuSet
    ldrh	r1, [r5, #0]
    lsl	r0, r1, #1
    ldr	r2, =LinkState + LinkState_packet_index
    add	r0, r0, r2
    ldrh	r1, [r0, #0]
    add	r1, #1
    strh	r1, [r0, #0]
    ldrh	r0, [r5, #0]
    ldr	r3, [sp, #0]
    cmp	r0, r3
    bne	.L_skip_5
    lsl	r0, r0, #1
    add	r0, r8
    ldrh	r0, [r0, #0]
    ldr	r7, =LinkState + LinkState_sum
    strh	r0, [r7, #0]
    movs	r0, #206
    lsl	r0, r0, #2
    add	r2, r6, r0
    ldrh	r1, [r5, #0]
    add	r2, r1, r2
    ldrb	r1, [r2, #0]
    add	r0, r1, #1
    strb	r0, [r2, #0]
    lsl	r1, r1, #24
    lsr	r1, r1, #24
    lsl	r0, r1, #2
    add	r0, r0, r1
    lsl	r0, r0, #4
    add	r0, r0, r1
    lsl	r0, r0, #2
    ldrh	r2, [r5, #0]
    movs	r3, #162
    add	r1, r2, #0
    mul	r1, r3
    add	r1, r1, r4
    add	r0, r0, r1
    ldrh	r4, [r7, #0]
    lsr	r2, r4, #1
    ldr	r1, [sp, #4]
    bl	CpuSet
.L_skip_5:
    ldrh	r2, [r5, #0]
    add	r2, r9
    movs	r1, #1
    add	r0, r1, #0
    ldrb	r7, [r2, #0]
    and	r0, r7
    strb	r0, [r2, #0]
    movs	r2, #206
    lsl	r2, r2, #2
    add	r0, r6, r2
    ldrh	r3, [r5, #0]
    add	r0, r3, r0
    ldrb	r4, [r0, #0]
    and	r1, r4
    strb	r1, [r0, #0]
    ldr	r7, =0xFFFFFBCA
    add	r7, sl
    mov	r8, r7
.L_skip_4:
    ldrh	r0, [r5, #0]
    lsl	r1, r0, #1
    movs	r2, #131
    lsl	r2, r2, #3
    add	r0, r6, r2
    add	r1, r1, r0
    movs	r2, #0
    strh	r2, [r1, #0]
    ldrh	r3, [r5, #0]
    lsl	r0, r3, #1
    ldr	r4, =LinkState + LinkState_packet_index
    add	r0, r0, r4
    strh	r2, [r0, #0]
    ldrh	r0, [r5, #0]
    add	r0, #1
    strh	r0, [r5, #0]
    ldr	r7, =LinkState + LinkState_player
    ldr	r0, [r7, #0]
    add	r0, #1
    str	r0, [r7, #0]
    cmp	r0, #1
    bgt	.L_skip_6
    b	.L_loop
.L_skip_6:
    ldr	r0, =0x00000346
    add	r0, r8
    strh	r2, [r0, #0]
    ldr	r0, =0x00000432
    add	r0, r8
    ldrh	r0, [r0, #0]
    b	.L_skip_7
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #0
.L_skip_7:
    add	sp, #8
    pop	{r3, r4, r5}
    mov	r8, r3
    mov	r9, r4
    mov	sl, r5
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary
