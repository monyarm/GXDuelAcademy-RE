#include "global.h"

void F_080F15CC(u8 *voice) {
    voice[14] = 0;
    voice[14] = SoundNoteInit(voice);
}
