#include "global.h"
#include "structs/PromptState.h"

void StrCopy(char *dst, const char *src);

void CreateQuestion(const char *question) {
    if (question != NULL) StrCopy(PromptState.lines[0], question);
    else PromptState.lines[0][0] = 0;
    PromptState.lines[1][0] = 0;
    PromptState.lines[2][0] = 0;
    PromptState.lines[3][0] = 0;
    PromptState.unused_802 = 7;
    PromptState.kind = PROMPT_MESSAGE;
    PromptState.unused_806[0] = 0;
    PromptState.step = 0;
    PromptState.answer = 0;
    PromptState.cursor = 0;
    PromptState.open = 1;
}
