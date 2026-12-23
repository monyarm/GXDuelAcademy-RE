#include "global.h"
#include "structs/MapMenu.h"
#include "strings/system_string.h"
#include "structs/DuelField.h"
#include "structs/DuelFieldState.h"
#include "structs/PromptState.h"

void AskMultiple(const char *text, const char *a, const char *b, const char *c);
void AskBinaryQuestion(const char *text, const char *yes, const char *no);
void F_08005E0C(void);
void SurrenderDuel(void);

/* the menu of a puzzle duel: start over, surrender or continue; 1 once an entry is chosen */
s32 RunPuzzleDuelMenu(void) {
    switch (DuelFieldState.unk_A) {
        case 0:
            if (DUEL_FIELD->select.unk_20_11 <= 9u)
                AskMultiple(NULL, str_start_over, str_surrender_2, str_continue);
            else AskBinaryQuestion(NULL, str_surrender_2, str_continue);
            DuelFieldState.unk_A++;
            break;
        case 1:
            if (!PromptState.unk_0_0) DuelFieldState.unk_A = 2;
            break;
        case 2: {
            u16 answer = PromptState.answer;

            if (DUEL_FIELD->select.unk_20_11 <= 9u) {
                switch (answer) {
                    case 0:
                        F_08005E0C();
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
