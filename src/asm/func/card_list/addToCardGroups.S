.file "addToCardGroups.S"
.thumb
AddToCardGroups:
    push	{r4, r5, r6, lr}
    add	r3, r0, #0
    lsl	r1, r1, #16
    lsr	r5, r1, #16
    lsl	r2, r2, #16
    lsr	r4, r2, #16
    ldr	r1, =card_stats
    lsl	r0, r5, #2
    add	r0, r0, r1
    ldr	r2, [r0, #0]
    movs	r0, #248
    lsl	r0, r0, #17
    and	r0, r2
    lsr	r0, r0, #20
    add	r6, r1, #0
    cmp	r0, #21
    beq	.L_skip
    cmp	r0, #22
    bne	.L_skip_2
    ldr	r0, =0x000012C8
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00003868
    b	.L_skip_3
    .ltorg
.L_skip:
    ldr	r0, =0x000012CA
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000041C8
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_2:
    movs	r0, #192
    lsl	r0, r0, #12
    and	r2, r0
    lsr	r0, r2, #18
    cmp	r0, #1
    beq	.L_skip_4
    cmp	r0, #1
    bgt	.L_skip_5
    cmp	r0, #0
    beq	.L_skip_6
    b	.L_skip_7
.L_skip_5:
    cmp	r0, #2
    beq	.L_skip_8
    cmp	r0, #3
    beq	.L_skip_9
    b	.L_skip_7
.L_skip_6:
    ldr	r0, =0x000012CC
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00004B28
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    ldr	r0, =0x000012CE
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00005488
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_8:
    ldr	r0, =0x000012D0
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00005DE8
    b	.L_skip_10
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_9:
    ldr	r0, =0x000012D2
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00006748
.L_skip_10:
    add	r0, r3, r2
    add	r0, r0, r1
    strh	r4, [r0, #0]
.L_skip_7:
    lsl	r0, r5, #2
    add	r0, r0, r6
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
    cmp	r0, #4
    bhi	.L_skip_11
    ldr	r0, =0x000012C2
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00001C48
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_11:
    cmp	r0, #6
    bhi	.L_skip_12
    ldr	r0, =0x000012C4
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000025A8
    b	.L_skip_3
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_12:
    ldr	r0, =0x000012C6
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00002F08
.L_skip_3:
    add	r0, r3, r2
    add	r0, r0, r1
    strh	r4, [r0, #0]
    movs	r0, #150
    lsl	r0, r0, #5
    add	r2, r3, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000012E8
    add	r0, r3, r2
    add	r0, r0, r1
    strh	r4, [r0, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
