#include "global.h"
#include "game/text.h"
#include "structs/StudentRankingScreen.h"
#include "structs/TextState.h"

const char *LoadDuelistFullName(u32 character);
void DrawTilesOnTallMap(u16 row, u16 size, u16 *map, u16 tile);

/* draws a ranked student's rank, score and name into the tiles from `tile` on, and shows them at `row` */
void DrawRankingRow(u16 rank, u16 score, u16 row, u16 tile, u16 student) {
    InitTextCanvas(24, 2);
    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    DrawAsciiNumber(14, 3, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), rank);
    DrawAsciiNumber(47, 3, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), score);
    DrawText(66, 2, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY),
             LoadDuelistFullName(StudentRankingScreen.students[student].character));
    CopyTextToBg(BG_TILE_ADDRESS(0, tile), 0);
    DrawTilesOnTallMap(row, 0x218, BG_MAP_CELL(22, 3, 0), tile);
}
