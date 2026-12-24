#include "global.h"
#include "structs/Mixer.h"

void InitSoundWithEchoUnit(s32 a0, s32 a1, s8 *echo_buffer) {
    InitSoundDriver();
    InitEchoUnit(echo_buffer);
}
