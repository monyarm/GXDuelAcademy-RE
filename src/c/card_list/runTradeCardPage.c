#include "global.h"
#include "audio_ids.h"
#include "structs/CardTrade.h"
#include "structs/SaveData.h"
#include "structs/SysState.h"
#include "game/save.h"
#include "game/gfx.h"

void DrawTradeSprites(void);
s32 FadeOut(u32 speed);
s32 OpenUnusedTrunkList(s32 a);
s32 RunTrunkListSteps(void);
u16 GetPickedListCard(void);

/* 1 to leave it */
s32 RunTradeCardPage(void) {
    switch (CardTrade.substep) {
        case 0:
            DrawTradeSprites();
            if (SysState.keys_pressed & (KEY_UP | KEY_DOWN)) {
                if (CardTrade.card) {
                    CardTrade.choice = ~CardTrade.choice;
                    PlaySfx(SOUND_CURSOR);
                } else {
                    PlaySfx(SOUND_ERROR);
                }
            } else if (SysState.keys_pressed & KEY_B) {
                CardTrade.step = 3;
                PlaySfx(SOUND_CANCEL);
                return 1;
            } else if (SysState.keys_pressed & KEY_A) {
                switch (CardTrade.choice) {
                    case 0:
                        PlaySfx(SOUND_CONFIRM);
                        CardTrade.substep++;
                        break;
                    case 1:
                        if (CardTrade.card) {
                            PlaySfx(SOUND_CONFIRM);
                            return 1;
                        }
                        break;
                }
            }
            return 0;
        case 1:
            DrawTradeSprites();
            if (FadeOut(SAVE_ANIMATION_SPEED + 1)) CardTrade.substep++;
            return 0;
        case 2:
            if (OpenUnusedTrunkList(0)) CardTrade.substep++;
            return 0;
        case 3:
            if (RunTrunkListSteps()) {
                if (GetPickedListCard()) CardTrade.card = GetPickedListCard();
                CardTrade.step = 0;
                CardTrade.substep = 0;
            }
            return 0;
    }
    return 1;
}
