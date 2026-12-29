#include "global.h"
#include "game/action.h"
#include "structs/DuelState.h"

void StrCopy(char *out, const char *text);
void QueueActionParams3(enum Action action, u32 a, u32 b, u32 c);

void ShowCutInSpeech(u32 speaker, const char *text) {
    StrCopy(DuelState.message, text);
    QueueActionParams3(ACTION_SHOW_CUT_IN, (u16)speaker, WORD_PARAMS(DuelState.message));
}
