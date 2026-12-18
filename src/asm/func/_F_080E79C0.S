.file "_F_080E79C0.S"
.thumb
F_080E79C0:
    push	{r4, r5, r6, lr}
    mov	r6, r8
    push	{r6}
    mov	r8, r0
    movs	r0, #32
    movs	r1, #8
    bl	F_080DEE70
    ldr	r2, =TextState
    movs	r0, #2
    neg	r0, r0
    ldrb	r1, [r2, #8]
    and	r0, r1
    movs	r1, #3
    neg	r1, r1
    and	r0, r1
    strb	r0, [r2, #8]
    ldr	r0, =font_desc_glyphs
    ldr	r0, [r0, #0]
    str	r0, [r2, #4]
    ldr	r3, =str_eventid
    movs	r0, #0
    movs	r1, #1
    movs	r2, #5
    bl	F_080E03B8
    ldr	r6, =debug_story_duels
    mov	r0, r8
    lsl	r4, r0, #7
    add	r4, r8
    lsl	r4, r4, #2
    add	r0, r4, r6
    ldrh	r3, [r0, #0]
    movs	r0, #64
    movs	r1, #1
    movs	r2, #7
    bl	F_080E08DC
    ldr	r3, =str_v_s_who
    movs	r0, #0
    movs	r1, #16
    movs	r2, #4
    bl	F_080E03B8
    ldr	r5, =debug_duelists_table
    mov	r0, r8
    bl	F_080E75A8
    lsl	r0, r0, #2
    add	r0, r0, r5
    ldr	r3, [r0, #0]
    movs	r0, #64
    movs	r1, #16
    movs	r2, #7
    bl	F_080E03B8
    add	r6, #2
    add	r4, r4, r6
    movs	r0, #0
    movs	r1, #32
    movs	r2, #7
    add	r3, r4, #0
    bl	F_080E03B8
    ldr	r0, =VRAM + 0x5C00
    movs	r1, #9
    bl	F_080E0A84
    pop	{r3}
    mov	r8, r3
    pop	{r4, r5, r6}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
