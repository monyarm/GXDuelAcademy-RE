.file "eventRoll7.S"
.thumb
EventRoll7:
    push	{r4, lr}
    ldrh	r0, [r0, #0]
    cmp	r0, #0
    beq	.L_skip_7
    cmp	r0, #1
    beq	.L_skip_8
    b	.L_skip_9
.L_skip_7:
    ldr	r0, =SaveData
    ldr	r1, =0x000060E8
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsr	r4, r0, #3
    cmp	r4, #6
    bhi	.L_skip_10
    ldr	r0, =UnkRam_03002EC0
    strh	r4, [r0, #36]
    movs	r0, #1
    movs	r1, #1
    bl	F_080E6CAC
    b	.L_skip_11
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
.L_skip_10:
    bl	Random
    add	r1, r0, #0
    ldr	r0, =0x0000FFFF
    and	r0, r1
    movs	r1, #7
    bl	Mod
    add	r4, r0, #0
.L_skip_11:
    ldr	r0, =UnkRam_03002EC0
    strh	r4, [r0, #36]
    ldr	r0, =SaveData
    ldr	r2, =SaveData_unk_5B06
    add	r0, r0, r2
    strh	r4, [r0, #0]
    bl	UpdateHeadChecksum
    b	.L_skip_9
    .ltorg
.L_skip_8:
    ldr	r0, =UnkRam_03002EC0
    ldr	r1, =SaveData
    ldr	r2, =SaveData_unk_5B06
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    strh	r1, [r0, #36]
.L_skip_9:
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
