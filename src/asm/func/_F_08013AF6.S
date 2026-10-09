.file "_F_08013AF6.S"
.thumb
    add	r0, r0, r1
    str	r0, [r7, #4]
    ldr	r0, [r7, #8]
F_08013AFC:
    add	r0, r0, r1
    str	r0, [r7, #8]
    b	F_08013B40
