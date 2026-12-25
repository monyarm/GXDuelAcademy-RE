#include "global.h"
#include "structs/StoryDuelRecord.h"
#include "structs/TextState.h"
#include "strings/system_string.h"
#include "game/text.h"

extern const char *const debug_duelists_table[];
extern const char str_v_s_who[], str_eventid[];
void DrawDebugStoryDuel(s32 index) {
    InitTextCanvas(32, 8);
    TextState.ascii = 0;
    TextState.large = 0;
    SELECT_FONT_GLYPHS();
    DrawText(0, 1, TEXT_CYAN, str_eventid);
    DrawAsciiNumber(64, 1, TEXT_WHITE, debug_story_duels[index].id);
    DrawText(0, 16, TEXT_GREEN, str_v_s_who);
    DrawText(64, 16, TEXT_WHITE, debug_duelists_table[GetDebugStoryDuelist(index)]);
    DrawText(0, 32, TEXT_WHITE, debug_story_duels[index].title);
    CopyTextToBg(BG_TILE_ADDRESS(1, 0xE0), 9);
}
