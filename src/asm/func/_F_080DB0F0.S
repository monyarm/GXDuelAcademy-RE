.file "_F_080DB0F0.S"
.thumb
F_080DB0F0:
    push	{r4, lr}
    sub	sp, #4
    ldr	r1, =REG_BLDCNT
    ldr	r2, =0x00003A44
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r3, #128
    lsl	r3, r3, #5
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_WIN0H
    movs	r2, #240
    strh	r2, [r0, #0]
    sub	r1, #14
    ldr	r3, =0x0000203C
    add	r0, r3, #0
    strh	r0, [r1, #0]
    ldr	r0, =REG_WIN1H
    strh	r2, [r0, #0]
    add	r1, #2
    ldr	r2, =0x00002020
    add	r0, r2, #0
    strh	r0, [r1, #0]
    add	r1, #2
    sub	r3, #253
    add	r0, r3, #0
    strh	r0, [r1, #0]
    add	r1, #2
    movs	r0, #59
    strh	r0, [r1, #0]
    movs	r2, #128
    lsl	r2, r2, #19
    ldrh	r0, [r2, #0]
    movs	r3, #200
    lsl	r3, r3, #7
    add	r1, r3, #0
    orr	r0, r1
    strh	r0, [r2, #0]
    ldr	r3, =scene_ending_congratulations
    movs	r4, #232
    lsl	r4, r4, #5
    str	r4, [sp, #0]
    movs	r0, #131
    movs	r1, #48
    movs	r2, #245
    bl	F_080DA438
    ldr	r0, =0x00000163
    ldr	r3, =scene_ending_king_of_games_title
    str	r4, [sp, #0]
    movs	r1, #64
    movs	r2, #155
    bl	F_080DA438
    movs	r0, #1
    add	sp, #4
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
