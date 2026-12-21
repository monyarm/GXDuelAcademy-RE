.file "eventCardMark.S"
.thumb
@ Event opcode 35: marks a card record via F_080E6CF8.
EventCardMark:
    push	{r4, lr}
    add	r4, r0, #0
    ldrh	r1, [r4, #0]
    lsl	r3, r1, #16
    lsr	r2, r3, #31
    lsr	r3, r3, #30
    movs	r0, #1
    and	r3, r0
    ldr	r0, =0x00003FFF
    and	r0, r1
    ldrh	r1, [r4, #2]
    bl	F_080E6CF8
    movs	r0, #1
    pop	{r4}
    pop	{r1}
    bx	r1
    .hword 0x0000   @ pad to 4-byte boundary before the pool
    .ltorg
