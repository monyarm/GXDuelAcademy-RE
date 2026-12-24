#include "global.h"
#include "structs/StudentRankingScreen.h"

extern const u16 bg_puzzle_map_3[], bg_puzzle_map_4[];
void DrawRankingRow(u16 rank, u16 score, u16 row, u16 tile, u16 student);
void CopyMapToTallMap(u16 row, u16 size, u16 *map, const u16 *cells, u8 palette);
void CopyScreenMap(void *cells, const void *map, u32 size, u32 bank, u32 first_tile);

/* draws the list of the ranked students; returns the row the player is in */
s32 DrawRankingList(void) {
    s32 row = 3;
    s32 player_row = 0;
    u16 rank = 0;
    s32 i, n;

    for (i = 0; i < NAMED_STUDENTS; i++) {
        if (StudentRankingScreen.students[i].rank > STUDENT_COUNT) continue;
        if (i == 0) {
            DrawRankingRow(StudentRankingScreen.students[0].rank, StudentRankingScreen.students[0].score, row,
                           49, 0);
            CopyScreenMap((u8 *)&VRAM + 0xD0C0, bg_puzzle_map_3, 0x220, 1, 0);
            row += 2;
            StudentRankingScreen.rows += 2;
            rank = StudentRankingScreen.students[0].rank;
        } else {
            u16 gap = (u16)(StudentRankingScreen.students[i].rank - rank) / 5u;

            for (n = 0; n < gap; n++) {
                CopyMapToTallMap(row, 0x120, (u16 *)((u8 *)&VRAM + 0xD000), bg_puzzle_map_4, 1);
                row++;
                StudentRankingScreen.rows++;
            }
            DrawRankingRow(StudentRankingScreen.students[i].rank, StudentRankingScreen.students[i].score, row,
                           i * 48 + 49, i);
            CopyMapToTallMap(row, 0x220, (u16 *)((u8 *)&VRAM + 0xD000), bg_puzzle_map_3, 1);
            row += 2;
            StudentRankingScreen.rows += 2;
            rank = StudentRankingScreen.students[i].rank;
        }
        if (StudentRankingScreen.students[i].character == 0) player_row = StudentRankingScreen.rows - 2;
    }
    return player_row;
}
