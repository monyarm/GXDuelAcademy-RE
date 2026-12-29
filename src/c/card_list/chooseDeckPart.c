#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"

void LoadListButton(u32, u32);
void PlaySfx(enum Sound);

void ChooseDeckPart(u16 choice) {
    if (CardListScreen.box_choice != choice) {
        CardListScreen.box_choice = choice;
        LoadListButton(2, CardListScreen.box_choice);
        PlaySfx(SOUND_CURSOR);
    }
}
