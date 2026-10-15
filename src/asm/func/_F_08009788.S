.file "_F_08009788.S"
.thumb
    push	{r4, lr}
    add	r4, r0, #0
    lsl	r4, r4, #24
    lsr	r4, r4, #24
    ldr	r0, =str_select_type
    bl	CreateQuestion
    ldr	r0, =PromptState
    ldr	r1, =0x00000801
    add	r2, r0, r1
    movs	r1, #5
    strb	r1, [r2, #0]
    ldr	r1, =0x00000812
    add	r0, r0, r1
    strb	r4, [r0, #0]
    bl	F_08095080
    pop	{r4}
    pop	{r0}
    bx	r0
    .ltorg
