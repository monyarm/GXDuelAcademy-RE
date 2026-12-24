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
    DrawAsciiNumber(14, 3, 8 << 4 | TEXT_WHITE, rank);
    DrawAsciiNumber(47, 3, 8 << 4 | TEXT_WHITE, score);
    DrawText(66, 2, 8 << 4 | TEXT_WHITE,
             LoadDuelistFullName(StudentRankingScreen.students[student].character));
    CopyTextToBg((u8 *)&VRAM + tile * 32, 0);
    DrawTilesOnTallMap(row, 0x218, (u16 *)((u8 *)&VRAM + 0xB006), tile);
}
