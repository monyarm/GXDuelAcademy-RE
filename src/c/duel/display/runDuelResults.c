#include "global.h"
#include "audio_ids.h"
#include "structs/DuelEndScreen.h"
#include "game/objanime.h"
#include "structs/SysState.h"

#define SCROLL_RESULTS()                   \
    {                                      \
        vu16 *offset = &REG_BG2VOFS;       \
        s32 scroll = DuelEndScreen.scroll; \
                                           \
        *offset = -scroll;                 \
    }

void DrawDuelResultsArrows(void);
void PlaySfx(enum Sound sound);

/* the results of a duel: Up and Down scroll them, A or B leaves; 1 then */
s32 RunDuelResults(void) {
    if (SysState.keys_held & KEY_UP) {
        s32 scroll = DuelEndScreen.scroll;

        if (DuelEndScreen.final ? scroll <= 55 : scroll <= 23) {
            ObjAnimeSetAnim(&DuelEndScreen.arrow, 2, 1);
            DuelEndScreen.scroll += 4;
            SCROLL_RESULTS();
        }
    }
    if (SysState.keys_held & KEY_DOWN) {
        s32 scroll = DuelEndScreen.scroll;
        s32 height;

        scroll = (DuelEndScreen.final ? 56 : 24) - scroll;
        height = DuelEndScreen.height;
        if (DuelEndScreen.final ? scroll + 96 < height : scroll + 128 < height) {
            ObjAnimeSetAnim(&DuelEndScreen.arrow, 1, 1);
            DuelEndScreen.scroll -= 4;
            SCROLL_RESULTS();
        }
    }
    DrawDuelResultsArrows();
    if (SysState.keys_pressed & (KEY_A | KEY_B)) {
        PlaySfx(SOUND_CANCEL);
        return 1;
    }
    return 0;
}
