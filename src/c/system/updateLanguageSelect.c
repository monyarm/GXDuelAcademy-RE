#include "global.h"
#include "game/fade.h"
#include "game/gfx.h"
#include "game/screen.h"
#include "structs/SaveData.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u16 card_total_number;
extern u8 MenuTextCanvas[];
void OpenCardDetailScreen(u16 card, u16 frames_left, const void *sprites, void *text_canvas);
u16 RunCardDetailScreen(void);
void SetLanguage(u16 language);
void DrawPushSelectButton(void);
void DrawLanguageSelectCard(u16 card);

#define SHOWN_CARD LANGUAGE_SELECT_SCREEN->card
#define SHOW_CARD(change)                   \
    {                                       \
        change;                             \
        DrawLanguageSelectCard(SHOWN_CARD); \
    }

/* up and down go to the next card, left and right 10 and L and R 100 further; Select switches the language, A shows
   the card's details. Returns 1 for B */
s32 UpdateLanguageSelect(void) {
    switch (SysState.step_3) {
        case 1:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
                OpenCardDetailScreen(SHOWN_CARD, 0, &NextScreen, MenuTextCanvas);
                SysState.step_3++;
            }
            break;
        case 2:
            if (RunCardDetailScreen()) SysState.step_3++;
            break;
        case 3:
            SysState.step_3 = 0;
            SysState.step_2--;
            break;
        default:
            if (SysState.keys_pressed & KEY_UP)
                if (SHOWN_CARD > 1) SHOW_CARD(SHOWN_CARD--)
            if (SysState.keys_pressed & KEY_DOWN)
                if (SHOWN_CARD < card_total_number) SHOW_CARD(SHOWN_CARD++)
            if (SysState.keys_pressed & KEY_LEFT) {
                if (SHOWN_CARD > 10) SHOW_CARD(SHOWN_CARD -= 10)
                else SHOW_CARD(SHOWN_CARD = 1)
            }
            if (SysState.keys_pressed & KEY_RIGHT) {
                if (SHOWN_CARD < card_total_number) SHOW_CARD(SHOWN_CARD += 10)
                else SHOW_CARD(SHOWN_CARD = card_total_number)
            }
            if (SysState.keys_pressed & KEY_L) {
                if (SHOWN_CARD > 100) SHOW_CARD(SHOWN_CARD -= 100)
                else SHOW_CARD(SHOWN_CARD = 1)
            }
            if (SysState.keys_pressed & KEY_R) {
                if (SHOWN_CARD < card_total_number - 101) SHOW_CARD(SHOWN_CARD += 100)
                else SHOW_CARD(SHOWN_CARD = card_total_number)
            }
            if (SysState.keys_pressed & KEY_SELECT) {
                SetLanguage(REGION_JP ? (SAVE_LANGUAGE + 1) % 2 : IS_JAPANESE_ROM());
                DrawPushSelectButton();
            }
            if (SysState.keys_pressed & KEY_B) return 1;
            if (SysState.keys_pressed & KEY_A) SysState.step_3 = 1;
            break;
    }
    return 0;
}
