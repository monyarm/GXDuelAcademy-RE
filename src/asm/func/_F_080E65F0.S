.file "_F_080E65F0.S"
.thumb
F_080E65F0:
    push	{r4, r5, r6, r7, lr}
    ldr	r5, =SaveData
    ldr	r0, =SaveData_unk_5B04
    add	r6, r5, r0
    movs	r0, #128
    lsl	r0, r0, #8
    ldrh	r1, [r6, #0]
    and	r0, r1
    cmp	r0, #0
    beq	.L_skip
    bl	F_080E64BC
    bl	UpdateHeadChecksum
.L_skip:
    movs	r7, #0
    ldr	r4, =0x00007FFF
    ldrh	r6, [r6, #0]
    and	r4, r6
    cmp	r4, #0
    beq	.L_skip_2
    ldr	r2, =UnkRam_0200384D - SaveData
    add	r6, r5, r2
    lsl	r0, r4, #3
    add	r3, r0, r5
.L_loop:
    ldr	r1, =0x00004F04
    add	r0, r3, r1
    ldrh	r2, [r0, #0]
    cmp	r2, #63
    bls	.L_skip_3
    add	r1, #2
    add	r0, r3, r1
    ldrb	r0, [r0, #0]
    lsl	r1, r0, #30
    lsr	r0, r1, #30
    cmp	r0, #3
    beq	.L_skip_3
    cmp	r2, #64
    bne	.L_skip_4
    ldrb	r2, [r6, #0]
    lsl	r0, r2, #26
    lsr	r1, r1, #30
    lsr	r0, r0, #30
    cmp	r1, r0
    bls	.L_skip_3
.L_skip_4:
    add	r7, r4, #0
    b	.L_skip_2
    .ltorg
.L_skip_3:
    sub	r3, #8
    sub	r4, #1
    cmp	r4, #0
    bne	.L_loop
.L_skip_2:
    add	r0, r7, #0
    pop	{r4, r5, r6, r7}
    pop	{r1}
    bx	r1
