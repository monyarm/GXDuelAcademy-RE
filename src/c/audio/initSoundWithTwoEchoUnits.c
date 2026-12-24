#include "global.h"
#include "structs/Mixer.h"

void InitSoundWithTwoEchoUnits(s32 a0, s32 a1, s8 *echo_buffer) {
    InitSoundDriver();
    InitTwoEchoUnits(echo_buffer);
}
