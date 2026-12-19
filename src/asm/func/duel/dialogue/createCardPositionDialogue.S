.file "createCardPositionDialogue.S"
.thumb
CreateCardPositionDialogue:
    push	{r4, r5, lr}
    add	r4, r1, #0
    add	r5, r2, #0
    lsl	r4, r4, #16
    lsr	r4, r4, #16
    lsl	r5, r5, #16
    lsr	r5, r5, #16
    bl	CreateQuestion
    ldr	r2, =PromptState
    ldr	r0, =PromptState_unk_801
    add	r1, r2, r0
    movs	r0, #4
    strb	r0, [r1, #0]
    movs	r3, #129
    lsl	r3, r3, #4
    add	r1, r2, r3
    ldr	r0, =0x00007FFF
    and	r4, r0
    ldr	r0, =0xFFFF8000
    ldrh	r3, [r1, #0]
    and	r0, r3
    orr	r0, r4
    strh	r0, [r1, #0]
    ldr	r0, =0x00000811
    add	r2, r2, r0
    lsl	r5, r5, #7
    movs	r0, #127
    ldrb	r1, [r2, #0]
    and	r0, r1
    orr	r0, r5
    strb	r0, [r2, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
    push	{r4, lr}
    lsl	r4, r3, #16
    lsr	r4, r4, #16
    bl	CreateQuestion
    ldr	r0, =PromptState
    ldr	r2, =PromptState_unk_802
    add	r1, r0, r2
    strb	r4, [r1, #0]
    ldr	r1, =PromptState_unk_801
    add	r0, r0, r1
    movs	r1, #7
    strb	r1, [r0, #0]
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
