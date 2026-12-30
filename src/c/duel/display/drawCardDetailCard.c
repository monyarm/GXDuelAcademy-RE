#include "global.h"
#include "sheets.h"
#include "game/card.h"
#include "game/gfx.h"
#include "structs/CardDetailScreen.h"
#include "structs/CardStats.h"

void ShowCardPicture(u16 *map, u16 cell, u16 card, u16 tile, u16 color);
u16 DrawPicture(u16 place, u16 color, u16 tile, const void *picture);
const void *GetCardFramePalette(u16 card);
void DrawCardNameOnBg(u16 card);
u16 HasVariableAtkDef(u16 card);
u16 DrawCardDetailStatTexts(u16 card);
void DrawCardDetailStats(u16 atk, u16 def);
extern const u8 icon_attribute_small_light[], icon_attribute_small_light_pal[], icon_attribute_small_trap[],
    icon_attribute_small_trap_pal[], icon_attribute_small_spell[], icon_attribute_small_spell_pal[],
    ui_duel_subtype_marks_pal_main[], scene_card_info_monster_card_frame[],
    scene_card_info_spell_trap_card_frame[];

#define DRAW_FRAME(scene)                                                \
    DrawPicture(0x1000, 5 * 16, 0xCA, scene);                            \
    LoadDataInWordChuncks(BG_PALETTE(5), GetCardFramePalette(card), 32); \
    DrawCardNameOnBg(card)

#define LOAD_ICON(icon, number)                                   \
    LOAD_PALETTES(OBJ_PALETTE(7), icon##_pal + (number) * 32, 1); \
    LoadDataInWordChuncks(OBJ_TILE_ADDRESS(CARD_DETAIL_ICON_TILE), icon + (number) * 128, 128)

/* the icon of a Spell or Trap and the mark of its subtype */
#define LOAD_SPELL_TRAP_ICONS(icon)                                            \
    LOAD_ICON(icon, 0);                                                        \
    if (subtype) {                                                             \
        LOAD_PALETTES(OBJ_PALETTE(8), ui_duel_subtype_marks_pal_main, 1);      \
        LoadDataInWordChuncks(OBJ_TILE_ADDRESS(CARD_DETAIL_MARK_TILE),         \
                              ui_duel_subtype_marks + (subtype - 1) * 32, 32); \
    }

/* the card of the detail screen: picture, frame, name, icons, and a monster's stats */
void DrawCardDetailCard(u16 card, u16 atk, u16 def) {
    u8 unused[64];
    u32 stats = card_stats[card];
    u32 attribute = CARD_STATS_ATTRIBUTE(stats);
    s32 race = CARD_STATS_RACE(stats);
    u32 subtype = CARD_STATS_SUBTYPE(stats);

    ShowCardPicture((void *)&VRAM, 130, card, 2, 16);
    switch (race) {
        case TYPE_TRAP:
            DRAW_FRAME(scene_card_info_spell_trap_card_frame);
            LOAD_SPELL_TRAP_ICONS(icon_attribute_small_trap)
            break;
        case TYPE_SPELL:
            DRAW_FRAME(scene_card_info_spell_trap_card_frame);
            LOAD_SPELL_TRAP_ICONS(icon_attribute_small_spell)
            break;
        case TYPE_DRAGON ... TYPE_REPTILE:
            DRAW_FRAME(scene_card_info_monster_card_frame);
            LOAD_ICON(icon_attribute_small_light, attribute - 1);
            LoadDataInWordChuncks(OBJ_TILE_ADDRESS(CARD_DETAIL_STAR_TILE), ui_system_debug_font + 32, 32);
            if (HasVariableAtkDef(card)) {
                if (!DrawCardDetailStatTexts(card)) DrawCardDetailStats(atk, def);
            } else {
                DrawCardDetailStats(atk, def);
            }
            break;
    }
}
