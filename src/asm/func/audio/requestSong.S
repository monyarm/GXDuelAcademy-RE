.file "requestSong.S"
.thumb
RequestSong:
    push	{r4, r5, lr}
    ldr	r2, =SoundDriver
    ldr	r4, =SoundDriver_unk_366
    add	r3, r2, r4
    movs	r4, #0
    movs	r5, #0
    strh	r0, [r3, #0]
    ldr	r3, =SoundDriver_unk_386
    add	r0, r2, r3
    strb	r1, [r0, #0]
    ldr	r1, =SoundDriver_unk_38B
    add	r0, r2, r1
    strb	r4, [r0, #0]
    str	r5, [r2, #16]
    add	r3, #22
    add	r1, r2, r3
    movs	r0, #255
    strb	r0, [r1, #0]
    movs	r4, #221
    lsl	r4, r4, #2
    add	r2, r2, r4
    add	r0, #1
    strh	r0, [r2, #0]
    pop	{r4, r5}
    pop	{r0}
    bx	r0
    .ltorg
