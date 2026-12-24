// compiler: agbcc
#include "global.h"
#include "structs/SoundDriver.h"

void StartSfx(void);
void StartRequestedSfx(void);

void F_080F1058(s32 a, s32 volume) {
    struct SoundDriver *driver = &SoundDriver;

    if (volume > 127) volume = 127;
    driver->unk_378 = volume;
    driver->unk_37A = a;
}

void StartSfxNow(void) {
    StartSfx();
    StartRequestedSfx();
}
