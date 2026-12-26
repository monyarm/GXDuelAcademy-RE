#include "global.h"
#include "game/text.h"
#include "strings/system_string.h"
#include "structs/SaveData.h"
#include "structs/TextState.h"

const char *LoadDuelistFullName(u32 character);

/* draws the player's name, dorm and exam scores into the tiles of the ranking's second page */
void LoadRankingScores(u16 written, u16 skill, u16 practical) {
    u16 total = written + skill + practical;
    const char *text, *exam;
    u16 tile;
    s32 i;

    TextState.large = 1;
    SELECT_FONT_GLYPHS();
    InitTextCanvas(8, 2);
    DrawText(2, 2, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), LoadDuelistFullName(0));
    CopyTextToBg(BG_TILE_ADDRESS(1, 0x101), 0);
    tile = 0x311;
    InitTextCanvas(24, 2);
    if (SaveData.player.dorm != DORM_OBELISK) {
        text = str_slifer_red;
        if (SaveData.player.dorm == DORM_RA) text = str_ra_yellow;
    } else text = str_obelisk_blue;
    DrawText(2, 2, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), text);
    CopyTextToBg(BG_TILE_ADDRESS(0, tile), 0);
    for (i = 0; i < 4; i++) {
        s32 score = 0;

        switch (i) {
            case 0:
                score = total;
                break;
            case 1:
                score = written;
                break;
            case 2:
                score = skill;
                break;
            case 3:
                score = practical;
                break;
        }
        tile = 0x341 + i * 12;
        InitTextCanvas(6, 2);
        DrawSjisNumber(30, 3, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), score);
        CopyTextToBg(BG_TILE_ADDRESS(0, tile), 0);
    }
    for (i = 0; i < 3; i++) {
        switch (i) {
            case 0:
                exam = str_written_exam;
                break;
            case 1:
                exam = str_skill_exam;
                break;
            case 2:
                exam = str_practical_exam;
                break;
        }
        tile = 0x371 + i * 32;
        InitTextCanvas(16, 2);
        DrawText(2, 2, TEXT_ON(TEXT_WHITE, TEXT_DARK_GRAY), exam);
        CopyTextToBg(BG_TILE_ADDRESS(0, tile), 0);
    }
}
