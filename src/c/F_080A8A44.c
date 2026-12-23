#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void F_080AA048(void);
void F_080A9D9C(void);

void F_080A8A44(void) {
    if (NAME_ENTRY_SCREEN->unk_0_7 <= 14u) NAME_ENTRY_SCREEN->unk_0_7++;
    else NAME_ENTRY_SCREEN->unk_0_7 = 0;
    F_080AA048();
    F_080A9D9C();
    PlaySfx(SOUND_CURSOR);
}
