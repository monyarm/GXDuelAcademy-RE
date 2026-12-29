#include "global.h"
#include "structs/CardDetailScreen.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/save.h"
#include "game/gfx.h"

void DrawCardDetailName(void);

#define TEXT_HEIGHT_SHOWN 128

/* the keys of a card's page: scrolling its text, and the language of its name; returns 1 to close it */
u16 UpdateCardDetailScreen(void) {
    if (SysState.keys_pressed & (KEY_A | KEY_B)) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    if (CardDetailScreen.frames_left && --CardDetailScreen.frames_left == 0) return 1;
    if (SysState.keys_held & KEY_DOWN) {
        s32 height = SAVE_ANIMATION_SPEED + 1 + TEXT_HEIGHT_SHOWN;

        if (CardDetailScreen.text_scroll + height < CardDetailScreen.text_height)
            CardDetailScreen.text_scroll += SAVE_ANIMATION_SPEED + 1;
        else if (CardDetailScreen.text_scroll + TEXT_HEIGHT_SHOWN < CardDetailScreen.text_height)
            CardDetailScreen.text_scroll++;
    }
    if (SysState.keys_held & KEY_UP) {
        if (CardDetailScreen.text_scroll > SAVE_ANIMATION_SPEED + 1)
            CardDetailScreen.text_scroll -= SAVE_ANIMATION_SPEED + 1;
        else if (CardDetailScreen.text_scroll > 0) CardDetailScreen.text_scroll--;
    }
    if (SysState.keys_pressed & KEY_SELECT) {
        if (REGION_JP ? SAVE_LANGUAGE == 0 : IS_JAPANESE_ROM()) {
            CardDetailScreen.japanese_names = ~CardDetailScreen.japanese_names;
            DrawCardDetailName();
        }
    }
    return 0;
}
