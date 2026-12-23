#include "global.h"
#include "structs/Mixer.h"

void F_080EF248(s32 a0, s32 a1, s8 *echo_buffer) {
    F_080EF164();
    InitEchoUnit(echo_buffer);
}
