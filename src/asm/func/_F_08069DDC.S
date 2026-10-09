.file "_F_08069DDC.S"
.thumb
    ldr	r1, [r6, #0]
    lsl	r1, r1, #11
    lsr	r1, r1, #24
    ldrh	r3, [r6, #2]
    lsl	r2, r3, #19
    lsr	r2, r2, #24
    sub	r0, r0, r7
    lsl	r4, r0, #1
    add	r4, r4, r0
    lsl	r4, r4, #3
    add	r0, r6, #0
    add	r0, #20
    add	r0, r4, r0
    ldr	r3, [r0, #0]
    add	r0, r6, #0
    add	r0, #24
    add	r4, r4, r0
    ldr	r0, [r4, #0]
    str	r0, [sp, #0]
    add	r0, r7, #0
    .hword 0xE013   @ b.n	0x8069e2e
