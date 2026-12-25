#include "global.h"
#include "game/gfx.h"
#include "game/objanime.h"
#include "structs/CardTrade.h"

void ScrollTradeText(void);
void AddOamEntry8bpp(u32 position, u32 attr, u16 tile);

#define DRAW_CHOICES()                                               \
    for (i = 0; i < 6; i++) {                                        \
        AddOamEntry(SCREEN_POSITION(32 + i * 32, 120), OBJ_32x16,    \
                    OBJ_TILE(96 + i * 4, 0, 1 & ~CardTrade.choice)); \
        AddOamEntry(SCREEN_POSITION(32 + i * 32, 136), OBJ_32x16,    \
                    OBJ_TILE(160 + i * 4, 0, CardTrade.choice));     \
    }

/* in its own block, which the register allocation of the original needs */
#define SET_CURSOR_ANIM(anim)                        \
    do {                                             \
        ObjAnimeSetAnim(&CardTrade.cursor, anim, 1); \
    } while (0)

/* the sprites of the current step: the cursor, the chosen card, the texts at the bottom */
void DrawTradeSprites(void) {
    s32 i;
    u16 card;

    if (CardTrade.text_scrolls && CardTrade.step != 0) ScrollTradeText();
    if (CardTrade.signal_shown) {
        if (CardTrade.step != 2) ObjAnimeSetAnim(&CardTrade.signal, 2, 1);
        else ObjAnimeUpdate(&CardTrade.signal);
        ObjAnimeDraw(&CardTrade.signal, SCREEN_POSITION(0, 32), 0, 0);
    }
    switch (CardTrade.step) {
        case 0:
        case 1:
        case 3:
        case 4:
            if (!CardTrade.failed && !CardTrade.too_many) {
                SET_CURSOR_ANIM(0);
                ObjAnimeDraw(&CardTrade.cursor,
                             !CardTrade.choice ? SCREEN_POSITION(16, 120) : SCREEN_POSITION(16, 136), 0, 0);
                SET_CURSOR_ANIM(1);
                ObjAnimeDraw(&CardTrade.cursor,
                             !(~CardTrade.choice & 1) ? SCREEN_POSITION(16, 120) : SCREEN_POSITION(16, 136),
                             0, 0);
            }
            break;
    }
    if (CardTrade.step <= 2 || !(card = CardTrade.received_card)) card = CardTrade.card;
    if (card) {
        AddOamEntry(SCREEN_POSITION((s8)CardTrade.slide + 0x201, 49), OBJ_64x64, OBJ_TILE(0xE0, 0, 3));
        AddOamEntry8bpp(SCREEN_POSITION((s8)CardTrade.slide + 0x1405, 61), OBJ_32x32, 116);
    }
    switch (CardTrade.step) {
        case 0:
        case 1:
            DRAW_CHOICES();
            break;
        case 2:
            for (i = 0; i < 6; i++)
                AddOamEntry(SCREEN_POSITION(16 + i * 32, 128), OBJ_32x16, OBJ_TILE(480 + i * 4, 0, 1));
            break;
        case 3:
        case 4:
            if (CardTrade.failed) {
                if (CardTrade.step > 3 || CardTrade.substep) {
                    for (i = 0; i < 3; i++)
                        AddOamEntry(SCREEN_POSITION(16 + i * 64, 120), OBJ_64x32,
                                    OBJ_TILE(608 + i * 8, 0, 1));
                    AddOamEntry(SCREEN_POSITION(16 + i * 64, 120), OBJ_16x32, OBJ_TILE(608 + i * 8, 0, 1));
                } else {
                    for (i = 0; i < 6; i++)
                        AddOamEntry(SCREEN_POSITION(16 + i * 32, 128), OBJ_32x16,
                                    OBJ_TILE(544 + i * 4, 0, 1));
                }
            } else if (CardTrade.too_many) {
                for (i = 0; i < 6; i++)
                    AddOamEntry(SCREEN_POSITION(16 + i * 64, 120), OBJ_64x32, OBJ_TILE(736 + i * 8, 0, 1));
            } else {
                DRAW_CHOICES();
            }
            break;
    }
}
