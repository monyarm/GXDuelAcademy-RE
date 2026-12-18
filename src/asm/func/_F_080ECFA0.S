.file "_F_080ECFA0.S"
.thumb
F_080ECFA0:
    push	{r4, lr}
    sub	sp, #4
    add	r2, r1, #0
    lsl	r0, r0, #3
    ldr	r1, =UnkRam_03002E90
    add	r4, r0, r1
    cmp	r2, #0
    bne	.L_skip
    ldr	r0, [r4, #0]
    movs	r2, #128
    lsl	r2, r2, #2
    add	r1, r2, #0
    ldrh	r2, [r0, #12]
    orr	r1, r2
    strh	r1, [r0, #12]
    b	.L_skip_2
    .ltorg
.L_skip:
    cmp	r3, #36
    beq	.L_skip_3
    ldr	r0, =BaseMemoryAddr
    lsl	r1, r2, #1
    add	r1, r1, r2
    lsl	r1, r1, #2
    add	r1, r1, r0
    ldr	r0, =0x00004CEC
    add	r1, r1, r0
    ldrb	r1, [r1, #0]
    lsl	r0, r1, #29
    movs	r3, #36
    cmp	r0, #0
    bge	.L_skip_3
    add	r3, r2, #0
.L_skip_3:
    add	r0, r3, #0
    bl	F_080EB584
    add	r3, r0, #0
    lsl	r1, r3, #8
    ldr	r0, =ui_pda_duelist_icons
    add	r1, r1, r0
    ldr	r0, [r4, #0]
    ldrh	r0, [r0, #8]
    lsl	r0, r0, #20
    lsr	r0, r0, #14
    ldr	r2, =OBJ_VRAM
    add	r0, r0, r2
    movs	r2, #232
    str	r2, [sp, #0]
    movs	r2, #8
    movs	r3, #4
    bl	F_080E3DA8
    ldr	r1, [r4, #0]
    ldr	r0, =0x0000FCFF
    ldrh	r2, [r1, #12]
    and	r0, r2
    strh	r0, [r1, #12]
.L_skip_2:
    add	sp, #4
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
