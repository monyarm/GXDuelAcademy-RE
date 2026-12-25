#include "global.h"
#include "structs/TextState.h"
#include "game/text.h"
#include "strings/system_string.h"

void FillDuelRecordTextMap(void);

void DrawPdaDuelRecordLabels(void) {
    TextState.large = 0;
    TextState.pixels_4bpp = 1;
    InitTextCanvasWrap(11, 13, 1, 2);
    DrawCenteredText(0, 44, 2, str_result_record, 8, 7);
    DrawCenteredText(0, 44, 56, str_complete, 8, 7);
    DrawCenteredText(0, 44, 82, str_written_exam_record, 8, 7);
    CopyTextToBg(BG_TILE_ADDRESS(2, 0x14A), 0);
    TextState.pixels_4bpp = 0;
    FillDuelRecordTextMap();
}
