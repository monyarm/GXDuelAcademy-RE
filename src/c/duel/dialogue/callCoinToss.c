#include "global.h"
#include "game/action.h"
#include "game/duel.h"
#include "structs/DuelField.h"
#include "structs/PromptState.h"
#include "strings/system_string.h"

u32 Random(void);
void AskMultiple(const char *question, const char *a, const char *b, const char *c);
void AskYesOrNoQuestion(const char *text);
s32 FindSecondCoinToss(s32 player);
void QueueActionParams(enum Action action, u32 a, u32 b);

/* a called coin toss: TargetSelect.answers[0] gets whether the player was right */
s32 CallCoinToss(s32 player) {
    char text[128];

    switch (DUEL_FIELD->select.action_step) {
        case 0:
            if (player) PromptState.answer = Random() & 1;
            else AskMultiple(str_select_heads_or_tails, str_heads, str_tails, NULL);
            DUEL_FIELD->select.action_step++;
            return 0;
        case 1: {
            u16 toss = Random() & 1;
            u16 call = 1 - PromptState.answer;

            QueueActionParams(PLAYER_ACTION(player, ACTION_TOSS_COIN), toss, call);
            if (toss == call) DUEL_FIELD->select.answers[0] = 1;
            else DUEL_FIELD->select.answers[0] = 0;
            DUEL_FIELD->select.action_step++;
            return 0;
        }
        case 2:
            if (FindSecondCoinToss(player) > 4) {
                if (player) *(vu16 *)&DUEL_FIELD->select.answers[0]; /* read and dropped */
                else AskYesOrNoQuestion(str_redo_coin_toss);
                DUEL_FIELD->select.action_step++;
                return 0;
            }
            break;
        case 3:
            if (PromptState.answer) {
                DUEL_FIELD->select.action_step = 0;
                return 0;
            }
            break;
    }
    return 1;
}
