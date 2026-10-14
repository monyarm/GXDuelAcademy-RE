.file "_F_0809FEE8.S"
.thumb
    ldr	r1, =event_script_table
    lsl	r0, r0, #1
    add	r0, r0, r1
    ldrh	r0, [r0, #0]
    lsl	r0, r0, #1
    ldr	r1, =event_scripts
    add	r0, r0, r1
    bx	lr
    .ltorg
