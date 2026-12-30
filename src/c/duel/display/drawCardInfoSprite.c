#include "global.h"
#include "sheets.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/TokenRecord.h"

extern const struct TokenRecord token_records_lookup[];
extern const u8 icon_attribute_small_light[], icon_attribute_small_light_pal[], icon_attribute_small_trap[],
    icon_attribute_small_trap_pal[], icon_attribute_small_spell[], icon_attribute_small_spell_pal[],
    ui_duel_subtype_marks_pal_main[];
void RenderCardSpriteToVram(u32 token, u16 tile, u8 palette);
void BlitCardSpriteDirect(u32 card, u16 tile, u8 palette);
void LoadCardFrameScene(u32 color, u32 tile, const void *scene);
const void *GetCardFramePalette(u32 card);
void DrawCardNameOnObjCanvas(u8 location);
void DrawOriginalStats(u8 location);
void DrawTileSquare(u32 position, u16 tile, const u8 *tiles, u8 palette);
void DrawObjTile8bpp(u32 position, u16 tile, const u8 *pixels, u8 palette);

#define PICTURE_TILE 0x246
#define FRAME_TILE   0x1C2
#define ICON_TILE    0x1D6
#define MARK_TILE    0x204

#define IS_TOKEN IS_TOKEN_SLOT(LOCATION_SLOT(location))
#define TOKEN    token_records_lookup[LOCATION_CARD(location).card - 1]
#define STATS    card_stats[card]

#define LOAD_ICON(icon, number)                                    \
    LOAD_PALETTES(OBJ_PALETTE(15), icon##_pal + (number) * 32, 1); \
    DrawTileSquare(POSITION(6, 6), ICON_TILE, icon + (number) * 128, 15)

/* the icon of a Spell or Trap and the mark of its subtype */
#define LOAD_SPELL_TRAP_ICONS(icon)                                                                 \
    LOAD_ICON(icon, 0);                                                                             \
    if (subtype) {                                                                                  \
        LOAD_PALETTES(OBJ_PALETTE(7), ui_duel_subtype_marks_pal_main, 1);                           \
        DrawObjTile8bpp(POSITION(80, 5), MARK_TILE, ui_duel_subtype_marks + (subtype - 1) * 32, 7); \
    }

/* the small card under the field: picture, frame, name, attribute, and the stats and level or the subtype */
void DrawCardInfoSprite(u8 location) {
    u32 card = LOCATION_CARD(location).card;
    s32 attribute, race, level, subtype;
    s32 i;

    if (IS_TOKEN) attribute = TOKEN_ATTRIBUTE(TOKEN);
    else attribute = CARD_STATS_ATTRIBUTE(STATS);
    {
        s32 of_card;

        if (IS_TOKEN) of_card = TOKEN_RACE(TOKEN);
        else of_card = CARD_STATS_RACE(STATS);
        race = of_card;
    }
    if (IS_TOKEN) level = TOKEN.level;
    else level = CARD_STATS_LEVEL(STATS);
    {
        s32 of_card;

        if (!IS_TOKEN) of_card = CARD_STATS_SUBTYPE(STATS);
        else of_card = 0;
        subtype = of_card;
    }

    if (IS_TOKEN) RenderCardSpriteToVram(card, PICTURE_TILE, 10);
    else BlitCardSpriteDirect(card, PICTURE_TILE, 10);
    switch (race) {
        case TYPE_TRAP ... TYPE_SPELL:
            LoadCardFrameScene(14 * 16, FRAME_TILE, scene_card_info_spell_trap_card_frame);
            break;
        default:
            LoadCardFrameScene(14 * 16, FRAME_TILE, scene_card_info_monster_card_frame);
            break;
    }
    if (IS_TOKEN) LOAD_PALETTES(OBJ_PALETTE(14), card_frame_palettes_token, 1);
    else LoadDataInWordChuncks(OBJ_PALETTE(14), GetCardFramePalette(card), 32);
    DrawCardNameOnObjCanvas(location);

    switch (race) {
        case TYPE_TRAP:
            LOAD_SPELL_TRAP_ICONS(icon_attribute_small_trap)
            break;
        case TYPE_SPELL:
            LOAD_SPELL_TRAP_ICONS(icon_attribute_small_spell)
            break;
        case TYPE_DRAGON ... TYPE_REPTILE:
            LOAD_ICON(icon_attribute_small_light, attribute - 1);
            DrawOriginalStats(location);
            LOAD_ICON(icon_attribute_small_light, attribute - 1);
            /* a star for each level */
            for (i = 0; i < level; i++) {
                s32 step = 8;

                if (level > 10u) step = 7;
                DrawObjTile8bpp(POSITION(85 - i * step, 6), MARK_TILE, ui_duel_small_icons + 32, 0);
            }
            break;
    }
}
