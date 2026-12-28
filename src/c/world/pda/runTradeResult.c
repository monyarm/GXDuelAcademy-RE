#include "global.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"
#include "audio_ids.h"
#include "game/gfx.h"
#include "game/save.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/CardTrade.h"
#include "structs/ScreenWork.h"
#include "structs/SysState.h"

extern u8 CardTradeSprites[];
void DrawTradeSprites(void);
void LoadCardTradeScreen(s32 page);
void OpenCardDetailScreen(u32 card, u32 frames_left, void *sprites, void *text_canvas);
u16 RunCardDetailScreen(void);
s32 FadeOut(u32 speed);
s32 FadeIn(u32 speed);
void BgResetOffsets(void);

/* after a trade: the received card's details or the end; 1 to leave it */
s32 RunTradeResult(void) {
    if (CardTrade.substep != 3) DrawTradeSprites();
    switch (CardTrade.substep) {
        case 0:
            CardTrade.choice = 0;
            if (CardTrade.failed) {
                if (SysState.keys_pressed & (KEY_A | KEY_B)) CardTrade.substep++;
            } else if (CardTrade.too_many) {
                if (SysState.keys_pressed & (KEY_A | KEY_B)) {
                    PlaySfx(SOUND_CANCEL);
                    break;
                }
            } else {
                InitTextCanvasWrap(23, 4, 1, 2);
                TextState.large = 0;
                SELECT_FONT_GLYPHS();
                DrawText(2, 5, 0x2008, str_card_details);
                DrawText(2, 5, 7, str_card_details);
                DrawText(2, 21, 0x2008, str_end_trade);
                DrawText(2, 21, 7, str_end_trade);
                CopyTextToObj(OBJ_TILE_ADDRESS(96), 0);
                CardTrade.substep++;
            }
            return 0;
        case 1:
            if (CardTrade.failed) {
                if (!(SysState.keys_pressed & (KEY_A | KEY_B))) return 0;
                PlaySfx(SOUND_CANCEL);
                return 1;
            }
            if (SysState.keys_pressed & (KEY_UP | KEY_DOWN)) {
                CardTrade.choice = ~CardTrade.choice;
                PlaySfx(SOUND_CURSOR);
                return 0;
            }
            if (!(SysState.keys_pressed & KEY_A)) return 0;
            switch (CardTrade.choice) {
                case 0:
                    OpenCardDetailScreen(CardTrade.received_card, 0, CardTradeSprites, &ScreenWork);
                    PlaySfx(SOUND_CONFIRM);
                    CardTrade.substep++;
                    break;
                case 1:
                    PlaySfx(SOUND_CANCEL);
                    return 1;
            }
            return 0;
        case 2:
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) {
                BgResetOffsets();
                CardTrade.substep++;
            }
            return 0;
        case 3:
            if (RunCardDetailScreen()) {
                LoadCardTradeScreen(1);
                CardTrade.substep++;
            }
            return 0;
        case 4:
            if (FadeIn(SAVE_ANIMATION_SPEED + 1)) CardTrade.substep = 1;
            return 0;
    }
    return 1;
}
