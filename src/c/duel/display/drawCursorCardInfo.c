#include "global.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/DuelFieldState.h"
#include "structs/DuelState.h"
#include "structs/Duelist.h"

extern const u8 dragon_icon[], icon_palettes[], icon_attribute_large_light[],
    icon_attribute_large_light_pal[], icon_attribute_large_trap[], icon_attribute_large_trap_pal[],
    icon_attribute_large_spell[], icon_attribute_large_spell_pal[], icon_spell_trap_counter[],
    icon_spell_trap_pal[];
void ClearCursorInfo(void);
void DrawTokenNameInBar(u32 player, u32 token);
void DrawCardNameInBar(u32 player, u32 card);
void DrawCursorCardStats(u32 location);

/* the icons of the monster's current type and attribute */
#define LOAD_MONSTER_ICONS(monster)                                                                       \
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x180, dragon_icon + ((monster).race - 1) * 128, 2, 2);                 \
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x100, icon_palettes + ((monster).race - 1) * 32, 32);        \
    LoadTiles2D((u8 *)&OBJ_VRAM + 0x980, icon_attribute_large_light + ((monster).attribute - 1) * 128, 2, \
                2);                                                                                       \
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x120,                                                        \
                          icon_attribute_large_light_pal + ((monster).attribute - 1) * 32, 32)

/* what belongs to the attribute, or to a Spell or Trap */
#define ATTRIBUTE_ICON(stats, size, spell, trap, light) \
    (CARD_STATS_RACE(stats) == TYPE_SPELL  ? spell      \
     : CARD_STATS_RACE(stats) == TYPE_TRAP ? trap       \
                                           : light + (CARD_STATS_ATTRIBUTE(stats) - 2) * size)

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
                    LoadTiles2D((u8 *)&OBJ_VRAM + 0x980,
                                ATTRIBUTE_ICON(card_stats[SHOWN_CARD.card], 128, icon_attribute_large_spell,
                                               icon_attribute_large_trap, icon_attribute_large_light),
                                2, 2);
                    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x120,
                                          ATTRIBUTE_ICON(card_stats[LOCATION_CARD(location).card], 32,
                                                         icon_attribute_large_spell_pal,
                                                         icon_attribute_large_trap_pal,
                                                         icon_attribute_large_light_pal),
                                          32);
                    if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card])) {
                        LoadTiles2D((u8 *)&OBJ_VRAM + 0x180,
                                    icon_spell_trap_counter +
                                        (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card]) - 1) *
                                            128,
                                    2, 2);
                        LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 0x100, icon_spell_trap_pal, 32);
                    }
                }
            }
        }
    } else if (LOCATION_CARD(location).race <= TYPE_REPTILE) {
        if (!(DuelFieldState.flags & FIELD_INFO_STATS_DRAWN)) DrawCursorCardStats(location);
        AddOamEntry(SCREEN_POSITION(152, 144), OBJ_16x16, OBJ_TILE(12, 0, 8));
        AddOamEntry(SCREEN_POSITION(168, 144), OBJ_16x16, OBJ_TILE(76, 0, 9));
        for (i = 0; i < 4; i++) AddOamEntry(i * 32 | 145 << 16, OBJ_32x16, i * 4 + 320);
        AddOamEntry(SCREEN_POSITION(128, 145), OBJ_16x16, 336);
        AddOamEntry(SCREEN_POSITION(144, 145), OBJ_8x16, 338);
    } else {
        AddOamEntry(SCREEN_POSITION(224, 144), OBJ_16x16, OBJ_TILE(76, 0, 9));
        for (i = 0; i < 6; i++) AddOamEntry(i * 32 | 145 << 16, OBJ_32x16, i * 4 + 320);
        if (CARD_STATS_SUBTYPE(card_stats[LOCATION_CARD(location).card])) {
            AddOamEntry(SCREEN_POSITION(208, 144), OBJ_16x16, OBJ_TILE(12, 0, 8));
            AddOamEntry(SCREEN_POSITION(192, 145), OBJ_16x16, 344);
        } else {
            AddOamEntry(SCREEN_POSITION(192, 145), OBJ_32x16, 344);
        }
    }
}
