.file "_F_080E1E08.S"
.thumb
    add r2, r0, #0
    b .L_loop
.L_body:
    strb r0, [r2, #0]
    add r1, #1
    add r2, #1
.L_loop:
    ldrb r0, [r1, #0]
    cmp r0, #0
    bne .L_body
    movs r0, #0
    strb r0, [r2, #0]
    add r0, r2, #0
    bx lr
