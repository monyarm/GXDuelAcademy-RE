.file "_F_0807380C.S"
.thumb
F_0807380C:
    push	{r4, r5, r6, lr}
    sub	sp, #12
    add	r5, r0, #0
    movs	r6, #0
    bl	SaveDuelistsForAi
    cmp	r5, #255
    beq	.L_skip
    movs	r0, #1
    movs	r1, #0
    bl	FindFreeMonsterZone
    movs	r1, #1
    neg	r1, r1
    cmp	r0, r1
    beq	.L_skip
    ldr	r2, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r4, r0, #2
    add	r4, r4, r0
    lsl	r4, r4, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r1, =DUELIST_SIZE
    mul	r0, r1
    add	r4, r4, r0
    add	r4, r4, r2
    ldr	r0, [r4, #48]
    ldr	r1, =0xFFF00FFF
    and	r0, r1
    movs	r1, #128
    lsl	r1, r1, #12
    orr	r0, r1
    str	r0, [r4, #48]
    movs	r0, #1
    movs	r1, #0
    bl	FindFreeMonsterZone
    movs	r1, #255
    and	r0, r1
    lsl	r0, r0, #4
    ldr	r1, =0xFFFFF00F
    ldrh	r2, [r4, #50]
    and	r1, r2
    orr	r1, r0
    strh	r1, [r4, #50]
.L_skip:
    mov	r0, sp
    bl	F_08071BA0
    cmp	r0, #0
    beq	.L_skip_2
    ldr	r0, [sp, #0]
    lsl	r0, r0, #9
    cmp	r0, #0
    ble	.L_skip_3
    movs	r6, #1
.L_skip_3:
    mov	r0, sp
    ldrh	r1, [r0, #2]
    lsl	r1, r1, #22
    lsr	r1, r1, #29
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #27
    lsr	r0, r0, #29
    cmp	r1, r0
    ble	.L_skip_2
    movs	r6, #1
.L_skip_2:
    bl	RestoreDuelistsForAi
    add	r0, r6, #0
    add	sp, #12
    pop	{r4, r5, r6}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
