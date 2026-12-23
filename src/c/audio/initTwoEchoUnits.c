// compiler: agbcc
#include "global.h"
#include "structs/Mixer.h"

void InitTwoEchoUnits(s8 *buffer) {
    struct EchoUnit *units = EchoUnits;
    s8 *p;
    s32 i;
    units[0].buffer = buffer;
    units[1].buffer = units[2].buffer = buffer + ECHO_BUFFER_SIZE;
    p = buffer;
    i = 0;
    do {
        *p++ = 0;
        i++;
    } while (i < 2 * ECHO_BUFFER_SIZE);
}
