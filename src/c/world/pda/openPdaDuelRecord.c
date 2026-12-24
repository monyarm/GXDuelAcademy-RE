#include "global.h"
#include "game/gfx.h"
#include "structs/PdaScreen.h"
#include "structs/SaveData.h"

extern const u16 card_total_number;
extern const u8 ui_pda_record_digits[];
extern const u16 ui_pda_record_digits_pal[];

s32 GetCardCollectionCount(u32 character);
s32 CountRightExamQuestions(void);
s32 GetDuelStatByType(u32 character, u32 kind);
void DrawPdaDuelRecordLabels(void);
void DrawPdaDuelRecord(void);

s32 OpenPdaDuelRecord(void) {
    PdaScreen.cards_collected = GetCardCollectionCount(0) * 1000 / card_total_number;
    PdaScreen.exam_questions_right = CountRightExamQuestions() * 5;
    PdaScreen.wins = GetDuelStatByType(0, DUEL_STAT_WINS);
    PdaScreen.losses = GetDuelStatByType(0, DUEL_STAT_LOSSES);
    PdaScreen.draws = GetDuelStatByType(0, DUEL_STAT_DRAWS);
    FastClearMemory(&OAM, sizeof(OAM));
    LoadTiles2D((u8 *)&OBJ_VRAM + 25024, ui_pda_record_digits, 11, 2);
    LoadDataInWordChuncks((u8 *)&OBJ_PLTT + 256, ui_pda_record_digits_pal, 32);
    DrawPdaDuelRecordLabels();
    DrawPdaDuelRecord();
    return 1;
}
