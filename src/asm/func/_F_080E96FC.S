.file "_F_080E96FC.S"
.thumb
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    ldr	r2, =lesson_chapter_start
    add	r1, r0, #1
    lsl	r1, r1, #1
    add	r1, r1, r2
    lsl	r0, r0, #1
    add	r0, r0, r2
    ldrh	r1, [r1, #0]
    ldrh	r0, [r0, #0]
    sub	r0, r1, r0
    lsl	r0, r0, #16
    lsr	r0, r0, #16
    bx	lr
    .ltorg
