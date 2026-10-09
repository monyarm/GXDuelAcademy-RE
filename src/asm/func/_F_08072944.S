.file "_F_08072944.S"
.thumb
    push	{r4, lr}
    sub	sp, #48
    add	r4, r0, #0
    ldr	r1, =deck_story_reserved_row
    lsl	r0, r4, #1
    add	r0, r0, r4
    lsl	r0, r0, #2
    add	r0, r0, r1
    ldr	r1, [r0, #0]
    ldrh	r2, [r0, #4]
    movs	r0, #1
    bl	F_0800557C
    movs	r0, #0
    mov	r1, sp
    bl	F_08072378
    mov	r0, sp
    bl	F_08072598
    movs	r0, #1
    mov	r1, sp
    add	r2, r4, #0
    bl	F_080724B0
    add	r0, r4, #0
    bl	F_080728A4
    movs	r0, #1
    mov	r1, sp
    add	r2, r4, #0
    bl	F_080724B0
    add	sp, #48
    pop	{r4}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
