#include "global.h"
#include "flags.h"
#include "game/gfx.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

void FormatDate(u32 day, char *out, u32 with_weekday);
void PdaFormatTime(u32 day, char *out, u32 with_weekday);
u16 GetFlag(enum Flag flag);
const char *GetRankTitle(u32 rank);

/* the box behind the Duel Points: its left and right end, two tiles wide and high, and the digits (ui_pda_dp_digits,
   14 tiles wide; a digit is one tile wide and two high) */
#define DP_TILE(column, row) MAP_TILE((row) * 14 + (column) + 2, 12)

/* the right half of the PDA: the date, the player's name and title, and the Duel Points */
void ShowPdaScreen(void) {
    char date[32];
    u32 points = SaveData.duel_points;
    s32 y;
    const char *title;
    s32 row, column;
    u16 *cell;
    u16 tile;

    TextState.large = 1;
    TextState.pixels_4bpp = 1;
    InitTextCanvas(15, 20);
    y = 4;
    if (IS_JAPANESE_ROM()) FormatDate(SaveData.today, date, 1);
    else PdaFormatTime(SaveData.today, date, 1);
    DrawCenteredText(1, 60, y, date, 8, 7);
    y += 18;
    DrawText(16, y, TEXT_OUTLINE | TEXT_DARK_GRAY, str_name);
    DrawText(16, y, TEXT_WHITE, str_name);
    DrawText(60, y, TEXT_OUTLINE | TEXT_WHITE, SaveData.player.name);
    DrawText(60, y, TEXT_DARK_GRAY, SaveData.player.name);
    y += 18;
    TextState.large = 0;
    DrawCenteredText(1, 60, y, ui_title, 8, 7);
    y += 12;
    TextState.large = 1;
    if (GetFlag(FLAG_OCCULT_DUELIST) == 1) title = str_occult_duelist;
    else title = GetRankTitle(SaveData.player.rank);
    if (GetTextWidth(title) > 115) {
        TextState.large = 0;
        DrawCenteredText(1, 60, y + 1, title, 7, 8);
    } else DrawCenteredText(1, 60, y, title, 7, 8);
    y += 18;
    TextState.large = 0;
    DrawCenteredText(1, 60, y, str_duel_points, 8, 7);
    CopyTextToBg(BG_TILE_ADDRESS(2, 30), 0);
    TextState.pixels_4bpp = 0;
    cell = BG_MAP_CELL(2, 15, 0);
    tile = 30;
    for (row = 0; row < 20; row++) {
        u16 *next = cell + 32;

        for (column = 0; column < 15; column++) cell[column] = tile++;
        cell = next;
    }
    cell = BG_MAP_CELL(2, 17, 10);
    cell[0] = DP_TILE(10, 0);
    cell[1] = DP_TILE(11, 0);
    cell[32] = DP_TILE(10, 1);
    cell[33] = DP_TILE(11, 1);
    cell += 10;
    cell[0] = DP_TILE(12, 0);
    cell[1] = DP_TILE(13, 0);
    cell[32] = DP_TILE(12, 1);
    cell[33] = DP_TILE(13, 1);
    if (points > DUEL_POINTS_MAX) points = DUEL_POINTS_MAX;
    /* from the right */
    do {
        u16 digit = points % 10;

        cell--;
        cell[0] = DP_TILE(digit, 0);
        cell[32] = DP_TILE(digit, 1);
        points /= 10;
    } while (points != 0);
}
