#include "global.h"
#include "sheets.h"
#include "game/card_icons.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/duel_tiles.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

extern const u8 dragon_icon[], icon_palettes[];
void ClearCursorInfo(void);
void DrawTokenNameInBar(u32 player, u32 token);
void DrawCardNameInBar(u32 player, u32 card);
void DrawCursorCardStats(u32 location);

/* the icons of the monster's current type and attribute */
#define LOAD_MONSTER_ICONS(monster)                                                                     \
    LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_KIND_ICON), dragon_icon + ((monster).race - 1) * 128, 2, 2); \
    LoadDataInWordChuncks(OBJ_PALETTE(8), icon_palettes + ((monster).race - 1) * 32, 32);               \
    LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_ATTRIBUTE_ICON),                                             \
                icon_attribute_large_light + ((monster).attribute - 1) * 128, 2, 2);                    \
    LoadDataInWordChuncks(OBJ_PALETTE(9), icon_attribute_large_light_pal + ((monster).attribute - 1) * 32, 32)

#define SHOWN_CARD Duelist[LOCATION_PLAYER(location)].cards[slot]

/* the name, icons and values of the card under the cursor, at the bottom of the field */
void DrawCursorCardInfo(u8 location) {
    s32 i;

    if (!(DuelFieldState.flags & FIELD_INFO_LOADED)) {
        if (!(DuelFieldState.flags & FIELD_INFO_CLEARED)) {
            ClearCursorInfo();
            DuelFieldState.flags |= FIELD_INFO_CLEARED;
            return;
        }
        DuelFieldState.flags |= FIELD_INFO_LOADED;
        DuelFieldState.flags &= ~FIELD_INFO_CLEARED;
        if (DuelState.info_fixed) DuelFieldState.info_kept = 1;
        if (location != LOCATION_NONE) {
            u8 slot = LOCATION_SLOT(location);

            if (IS_TOKEN_SLOT(slot)) {
                DrawTokenNameInBar(LOCATION_PLAYER(location), SHOWN_CARD.card);
                LOAD_MONSTER_ICONS(SHOWN_CARD);
            } else {
                DrawCardNameInBar(LOCATION_PLAYER(location), SHOWN_CARD.card);
                if (SHOWN_CARD.race <= TYPE_REPTILE) {
                    LOAD_MONSTER_ICONS(SHOWN_CARD);
                } else {
                    ClearCursorInfo();
                    LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_ATTRIBUTE_ICON),
                                ATTRIBUTE_ICON(card_stats[SHOWN_CARD.card]), 2, 2);
                    LoadDataInWordChuncks(
                        OBJ_PALETTE(9), ATTRIBUTE_ICON_PALETTE(card_stats[LOCATION_CARD(location).card]), 32);
                    if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card])) {
                        LoadTiles2D(OBJ_TILE_ADDRESS(DUEL_TILE_KIND_ICON),
                                    SPELL_TRAP_ICON(card_stats[LOCATION_CARD(location).card]), 2, 2);
                        LOAD_PALETTES(OBJ_PALETTE(8), icon_spell_trap_pal, 1);
                    }
                }
            }
        }
    } else if (LOCATION_CARD(location).race <= TYPE_REPTILE) {
        if (!(DuelFieldState.flags & FIELD_INFO_STATS_DRAWN)) DrawCursorCardStats(location);
        AddOamEntry(SCREEN_POSITION(152, 144), OBJ_16x16, OBJ_TILE(DUEL_TILE_KIND_ICON, 0, 8));
        AddOamEntry(SCREEN_POSITION(168, 144), OBJ_16x16, OBJ_TILE(DUEL_TILE_ATTRIBUTE_ICON, 0, 9));
        for (i = 0; i < 4; i++) AddOamEntry(POSITION(i * 32, 145), OBJ_32x16, DUEL_TILE_CARD_NAME + i * 4);
        AddOamEntry(SCREEN_POSITION(128, 145), OBJ_16x16, DUEL_TILE_CARD_NAME + 16);
        AddOamEntry(SCREEN_POSITION(144, 145), OBJ_8x16, DUEL_TILE_CARD_NAME + 18);
    } else {
        AddOamEntry(SCREEN_POSITION(224, 144), OBJ_16x16, OBJ_TILE(DUEL_TILE_ATTRIBUTE_ICON, 0, 9));
        for (i = 0; i < 6; i++) AddOamEntry(POSITION(i * 32, 145), OBJ_32x16, DUEL_TILE_CARD_NAME + i * 4);
        if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card])) {
            AddOamEntry(SCREEN_POSITION(208, 144), OBJ_16x16, OBJ_TILE(DUEL_TILE_KIND_ICON, 0, 8));
            AddOamEntry(SCREEN_POSITION(192, 145), OBJ_16x16, DUEL_TILE_CARD_NAME + 24);
        } else {
            AddOamEntry(SCREEN_POSITION(192, 145), OBJ_32x16, DUEL_TILE_CARD_NAME + 24);
        }
    }
}
