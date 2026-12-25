#include "global.h"
#include "game/bg.h"
#include "game/card.h"
#include "game/duel.h"
#include "game/gfx.h"
#include "game/text.h"
#include "structs/CardStats.h"
#include "structs/Duelist.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

void ShowCardOrTokenPicture(void *map, u32 cell, u8 location, u32 tile, u32 color);
void LoadPicture4bppAs8bpp(u16 cell, u16 color, u16 tile, const void *scene);
const void *F_080DD7C4(u16 card);
void DrawTextMaskOnTiles(void *dst, u32 colors);
void F_08002B14(u8 location);
void DrawIconOn8bpp(u32 position, u32 canvas, u32 color, const void *tiles, const void *palette);
void DrawTile4bppOn8bpp(u32 position, u16 color, const void *tile, u32 canvas);
extern const u8 scene_card_info_monster_card_frame[], card_frame_palettes_token[];
extern const u8 icon_attribute_small_light[], icon_attribute_small_light_pal[], ui_system_debug_font[];

#define FRAME_TILE   (side * 296 + 2)
#define FRAME_CANVAS ((u16)FRAME_TILE | 14 << 16 | 0x4000000)
#define NAME_TILES   ((u8 *)&VRAM + 0x43C0 + side * 0x2500)

/* one of the two cards of a battle's picture: side 0 on the left, 1 on the right */
void LoadBattleCard(s32 side, u8 location) {
    u32 card = LOCATION_CARD(location).card;
    s32 i;
    void *map = (u8 *)&VRAM + side * 0x1000;
    u16 column = side * 14 + 3;
    u32 cell = column + 5 * 32;
    u32 tile = side * 200 + 0x252;
    u32 right = side & 1;

    ShowCardOrTokenPicture(map, cell, location, tile, (right * 4 + 3) << 4);
    LoadPicture4bppAs8bpp(side * 14 + 1 + (side * 64 + 1) * 32, (right + 1) << 4, FRAME_TILE,
                          scene_card_info_monster_card_frame);
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location)))
        LoadDataInWordChuncks((u8 *)&PLTT + (right + 1) * 32, card_frame_palettes_token, 32);
    else LoadDataInWordChuncks((u8 *)&PLTT + (right + 1) * 32, F_080DD7C4(card), 32);

    InitTextCanvas8bpp(14, 2);
    TextState.ascii = USES_ASCII_FONT();
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    F_08002B14(location);
    if (IS_TOKEN_SLOT(LOCATION_SLOT(location))) DrawTextMaskOnTiles(NAME_TILES, 0x808);
    else DrawTextMaskOnTiles(NAME_TILES, CARD_STATS_IS_MONSTER(card_stats[card]) ? 0x808 : 0x707);

    switch (LOCATION_CARD(location).race) {
        case TYPE_DRAGON ... TYPE_SPELL:
            DrawIconOn8bpp(SCREEN_POSITION(86, 6), FRAME_CANVAS, ((side & 1) + 11) << 4,
                           icon_attribute_small_light + (LOCATION_CARD(location).attribute - 1) * 128,
                           icon_attribute_small_light_pal + (LOCATION_CARD(location).attribute - 1) * 32);
            /* a star for each level, closer to each other when there are more than 9 */
            for (i = 0; i < LOCATION_CARD(location).level; i++) {
                if (LOCATION_CARD(location).level <= 9)
                    DrawTile4bppOn8bpp(SCREEN_POSITION(92 - i * 8, 22), 0, ui_system_debug_font + 32,
                                       FRAME_CANVAS);
                else
                    DrawTile4bppOn8bpp(SCREEN_POSITION(i * 80 / LOCATION_CARD(location).level + 20, 22), 0,
                                       ui_system_debug_font + 32, FRAME_CANVAS);
            }
    }
}
