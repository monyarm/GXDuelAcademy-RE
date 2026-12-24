#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void LoadListButton(u32, u32);
void PlaySfx(u32);

void F_080B1A1C(u16 choice) {
    if (CardListScreen.unk_1820_10 != choice) {
        CardListScreen.unk_1820_10 = choice;
        LoadListButton(2, CardListScreen.unk_1820_10);
        PlaySfx(SOUND_CURSOR);
    }
}
