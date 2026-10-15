.file "_F_080E75A8.S"
.thumb
    push	{r4, lr}
    ldr	r4, =duel_id_pairs
    ldr	r3, =duel_id_pair_index
    ldr	r2, =debug_story_duels
    lsl	r1, r0, #7
    add	r1, r1, r0
    lsl	r1, r1, #2
    add	r1, r1, r2
    ldrh	r1, [r1, #0]
    lsl	r0, r1, #1
    add	r0, r0, r3
    ldrh	r0, [r0, #0]
    lsl	r1, r0, #1
    add	r1, r1, r4
    ldr	r0, =0x00000FFF
    ldrh	r1, [r1, #0]
    and	r0, r1
    pop	{r4}
    pop	{r1}
    bx	r1
    .ltorg
