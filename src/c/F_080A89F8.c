#include "global.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "structs/ScreenWork.h"

void F_080AA048(void);
void F_080A9D9C(void);

void F_080A89F8(void) {
    if (NAME_ENTRY_SCREEN->unk_0_7 == 0) NAME_ENTRY_SCREEN->unk_0_7 = 15;
    else NAME_ENTRY_SCREEN->unk_0_7--;
    F_080AA048();
    F_080A9D9C();
    PlaySfx(SOUND_CURSOR);
}
