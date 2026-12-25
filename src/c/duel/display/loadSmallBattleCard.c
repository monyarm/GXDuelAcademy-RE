#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/Duelist.h"
extern const u16 ui_card_info_frame_small_pal_token[], token_thumb_palettes[][32], token_thumbs[][512];
extern const u16 ui_card_info_frame_small_pal_normal[][16], card_thumb_palettes[][32],
    card_thumb_bitmaps[][512];
#define LOAD_PICTURE(palettes, pictures)                                                     \
    {                                                                                        \
        palette = (player & 1) * 2 + 12;                                                     \
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + palette * 32, palettes[card], 64);           \
        pixels = pictures[card];                                                             \
        map = (u16 *)OBJ_TILE_ADDRESS(player ? 0x288 : 0x208);                               \
        for (y = 0; y < 4; y++) {                                                            \
            for (x = 0; x < 128; x++) map[x] = *pixels++ + (palette << 12) + (palette << 4); \
            map += 512;                                                                      \
        }                                                                                    \
    }

/* loads the small picture of a card in a battle as an OBJ, with its frame's palette */
void LoadSmallBattleCard(u32 player, u8 location) {
    u16 card = LOCATION_CARD(location).card;
    u8 slot = LOCATION_SLOT(location);
    u32 palette;
    const u16 *pixels;
    u16 *map;
    s32 x, y;
    u8 frame;

    if (IS_TOKEN_SLOT(slot)) {
        LOAD_PICTURE(token_thumb_palettes, token_thumbs);
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + ((player & 1) + 10) * 32, ui_card_info_frame_small_pal_token,
                              32);
    } else {
        LOAD_PICTURE(card_thumb_palettes, card_thumb_bitmaps);
        switch ((s32)CARD_KIND(card_stats[card])) {
            case CARD_KIND_SPELL:
            case CARD_KIND_TRAP:
                frame = CARD_KIND(card_stats[card]) - 3;
                break;
            default:
                frame = CARD_KIND(card_stats[card]);
                break;
        }
        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + ((player & 1) + 10) * 32,
                              ui_card_info_frame_small_pal_normal[frame], 32);
    }
}
