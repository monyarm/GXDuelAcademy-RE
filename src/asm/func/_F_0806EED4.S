.file "_F_0806EED4.S"
.thumb
F_0806EED4:
    push	{r4, r5, lr}
    add	r5, r0, #0
    ldr	r4, =card_number_to_id
    ldr	r3, =Duelist
    movs	r0, #127
    and	r0, r5
    lsl	r1, r0, #2
    add	r1, r1, r0
    lsl	r1, r1, #4
    movs	r0, #128
    and	r0, r5
    asr	r0, r0, #7
    ldr	r2, =DUELIST_SIZE
    mul	r0, r2
    add	r1, r1, r0
    add	r1, r1, r3
    ldrh	r1, [r1, #36]
    lsl	r0, r1, #17
    lsr	r0, r0, #16
    add	r0, r0, r4
    ldr	r1, =CARD_ZOLGA
    ldrh	r0, [r0, #0]
    cmp	r0, r1
    bne	.L_return
    ldr	r0, =MonsterRecord
    ldrb	r0, [r0, #3]
    lsl	r0, r0, #31
    movs	r2, #255
    and	r2, r5
    movs	r1, #227
    lsl	r1, r1, #21
    orr	r1, r2
    orr	r0, r1
    movs	r1, #0
    bl	TriggerCardEffectEventAtLocation
.L_return:
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
