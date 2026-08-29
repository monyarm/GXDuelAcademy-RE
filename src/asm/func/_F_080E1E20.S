.file "_F_080E1E20.S"
.thumb
    add r2, r0, #0
    b .L_scan
.L_skip:
    add r2, #1
.L_scan:
    ldrb r0, [r2, #0]
    cmp r0, #0
    bne .L_skip
    b .L_copy
.L_copybody:
    strb r0, [r2, #0]
    add r1, #1
    add r2, #1
.L_copy:
    ldrb r0, [r1, #0]
    cmp r0, #0
    bne .L_copybody
    movs r0, #0
    strb r0, [r2, #0]
    add r0, r2, #0
    bx lr
    .hword 0x0000
