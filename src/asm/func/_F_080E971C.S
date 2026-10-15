.file "_F_080E971C.S"
.thumb
    lsl	r0, r0, #16
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    ldr	r2, =lesson_chapter_start
    lsr	r0, r0, #15
    add	r0, r0, r2
    ldrh	r0, [r0, #0]
    add	r1, r0, r1
    lsl	r1, r1, #16
    lsr	r1, r1, #16
    add	r0, r1, #0
    bx	lr
    .ltorg
