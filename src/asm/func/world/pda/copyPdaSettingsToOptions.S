.file "copyPdaSettingsToOptions.S"
.thumb
CopyPdaSettingsToOptions:
    push	{r4, r5, r6, lr}
    ldr	r4, =SaveData
    ldr	r6, =PdaSettings
    ldrb	r3, [r6, #0]
    movs	r1, #24
    and	r1, r3
    movs	r0, #25
    neg	r0, r0
    ldrb	r2, [r4, #0]
    and	r0, r2
    orr	r0, r1
    movs	r1, #32
    and	r1, r3
    movs	r2, #33
    neg	r2, r2
    and	r0, r2
    orr	r0, r1
    movs	r5, #1
    movs	r1, #64
    and	r1, r3
    sub	r2, #32
    and	r0, r2
    orr	r0, r1
    lsr	r3, r3, #7
    lsl	r3, r3, #7
    movs	r1, #127
    and	r0, r1
    orr	r0, r3
    strb	r0, [r4, #0]
    ldr	r0, =rom_game_code + 0x2
    ldrh	r0, [r0, #0]
    lsr	r0, r0, #8
    cmp	r0, #74
    bne	.L_skip
    ldrb	r6, [r6, #1]
    lsl	r1, r6, #31
    lsr	r1, r1, #31
    and	r1, r5
    movs	r0, #2
    neg	r0, r0
    ldrb	r2, [r4, #1]
    and	r0, r2
    orr	r0, r1
    b	.L_skip_2
    .ltorg
.L_skip:
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r4, #1]
    and	r0, r1
.L_skip_2:
    strb	r0, [r4, #1]
    bl	UpdateHeadChecksum
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
