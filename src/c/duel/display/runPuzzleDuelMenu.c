#include "global.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"

void AskMultiple(const char *text, const char *a, const char *b, const char *c);
void AskBinaryQuestion(const char *text, const char *yes, const char *no);
void RestartPuzzleDuel(void);
void SurrenderDuel(void);

/* start over, surrender or continue; 1 once an entry is chosen */
s32 RunPuzzleDuelMenu(void) {
    switch (DuelFieldState.scratch) {
        case 0:
            if (DUEL_FIELD->select.puzzle_retries <= 9u)
                AskMultiple(NULL, str_start_over, str_surrender_2, str_continue);
            else AskBinaryQuestion(NULL, str_surrender_2, str_continue);
            DuelFieldState.scratch++;
            break;
        case 1:
            if (!PromptState.unk_0_0) DuelFieldState.scratch = 2;
            break;
        case 2: {
            u16 answer = PromptState.answer;

            if (DUEL_FIELD->select.puzzle_retries <= 9u) {
                switch (answer) {
                    case 0:
                        RestartPuzzleDuel();
                        return 1;
                    case 1:
                        SurrenderDuel();
                        return 1;
                    case 2:
                        return 1;
                }
            } else {
                switch (answer) {
                    case 0:
                        return 1;
                    case 1:
                        SurrenderDuel();
                        return 1;
                }
            }
            break;
        }
    }
    return 0;
}
