#include "global.h"
#include "audio_ids.h"
#include "structs/CardListScreen.h"
void LoadListButton(u32, u32 entry);
void PlaySfx(enum Sound sound);

/* chooses an entry of the menu, the low byte, if the menu shows it */
s32 ChooseListMenuEntry(u16 choice) {
    u32 entry = (u8)choice;
    u8 up = HIGH_BYTE(choice);

    if (HAS_BIT(CardListScreen.menu_entries, entry)) {
        CardListScreen.menu_entry = entry;
        if (entry == 0) {
            if (up) CardListScreen.lower_menu_half = 1;
            else CardListScreen.lower_menu_half = 0;
        }
        LoadListButton(1, CardListScreen.menu_entry);
        PlaySfx(SOUND_CURSOR);
        return 1;
    }
    PlaySfx(SOUND_ERROR);
    return 0;
}
