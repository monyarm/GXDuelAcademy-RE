.file "_F_080AA7C8.S"
.thumb
F_080AA7C8:
    push	{r4, r5, r6, lr}
    add	r4, r0, #0
    lsl	r1, r1, #16
    lsr	r6, r1, #16
    lsl	r2, r2, #16
    lsr	r5, r2, #16
    ldr	r1, =card_stats
    lsl	r0, r6, #2
    add	r0, r0, r1
    ldr	r0, [r0, #0]
    movs	r1, #240
    lsl	r1, r1, #21
    and	r0, r1
    lsr	r0, r0, #25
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
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip:
    cmp	r0, #6
    bhi	.L_skip_3
    ldr	r0, =0x000012C4
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000025A8
    b	.L_skip_2
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_3:
    ldr	r0, =0x000012C6
    add	r2, r4, r0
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
    add	r0, r6, #0
    bl	GetFusionMaterialCount
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    cmp	r0, #2
    bne	.L_skip_4
    ldr	r0, =0x000012C8
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00003868
    b	.L_skip_5
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_4:
    cmp	r0, #2
    bls	.L_skip_6
    ldr	r0, =0x000012CA
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000041C8
.L_skip_5:
    add	r0, r4, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
.L_skip_6:
    add	r0, r6, #0
    bl	IsEffectMonster
    cmp	r0, #0
    beq	.L_skip_7
    ldr	r0, =0x000012CC
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x00004B28
    add	r0, r4, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
.L_skip_7:
    movs	r0, #150
    lsl	r0, r0, #5
    add	r2, r4, r0
    ldrh	r1, [r2, #0]
    add	r0, r1, #1
    strh	r0, [r2, #0]
    lsl	r1, r1, #16
    lsr	r1, r1, #15
    ldr	r2, =0x000012E8
    add	r0, r4, r2
    add	r0, r0, r1
    strh	r5, [r0, #0]
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .ltorg
