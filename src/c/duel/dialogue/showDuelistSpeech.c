#include "global.h"
#include "game/action.h"
#include "structs/DuelState.h"

void StrCopy(char *out, const char *text);
void QueueActionParams3(u32 action, u32 a, u32 b, u32 c);

void ShowDuelistSpeech(u32 speaker, const char *text) {
    StrCopy(DuelState.message, text);
    QueueActionParams3(ACTION_DUELIST_SPEAKS, (u16)speaker, WORD_PARAMS(DuelState.message));
}
