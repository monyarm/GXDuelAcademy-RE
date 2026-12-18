.file "_F_08085F34.S"
.thumb
F_08085F34:
    push	{r4, r5, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    ldr	r0, =0x000012CC
    add	r3, r4, r0
    ldrh	r2, [r3, #0]
    add	r0, r2, #1
    strh	r0, [r3, #0]
    lsl	r2, r2, #16
    lsr	r2, r2, #15
    ldr	r3, =0x00004B28
    add	r0, r4, r3
    add	r0, r0, r2
    strh	r5, [r0, #0]
    ldr	r3, =PlayerDuelData
    movs	r0, #127
    and	r0, r1
    lsl	r2, r0, #2
    add	r2, r2, r0
    lsl	r2, r2, #4
    movs	r0, #128
    and	r0, r1
    lsl	r0, r0, #16
    lsr	r0, r0, #23
    ldr	r1, =PLAYER_DUEL_DATA_SIZE
    mul	r0, r1
    add	r2, r2, r0
    add	r2, r2, r3
    add	r2, #49
    ldrb	r2, [r2, #0]
    lsl	r1, r2, #28
    lsr	r0, r1, #28
    cmp	r0, #4
    bhi	.L_skip
    ldr	r0, =0x000012C2
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00001C48
    b	.L_skip_2
    .ltorg
.L_skip:
    lsr	r0, r1, #28
    cmp	r0, #6
    bhi	.L_skip_3
    ldr	r3, =0x000012C4
    add	r2, r4, r3
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000025A8
    b	.L_skip_2
    .ltorg
.L_skip_3:
    ldr	r3, =0x000012C6
    add	r2, r4, r3
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00002F08
.L_skip_2:
    add	r0, r4, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
    movs	r3, #150
    lsl	r3, r3, #5
    add	r2, r4, r3
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000012E8
    add	r0, r4, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
