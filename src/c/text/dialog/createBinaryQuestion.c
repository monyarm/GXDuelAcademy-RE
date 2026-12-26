#include "global.h"
#include "structs/PromptState.h"
#include "strings/system_string.h"

void StrCopy(char *dst, const char *src);
void CreateQuestion(const char *question);

/* yes and no where no answers are given */
void CreateBinaryQuestion(const char *question, const char *first, const char *second) {
    CreateQuestion(question);
    if (first != NULL) StrCopy(PromptState.lines[1], first);
    else StrCopy(PromptState.lines[1], str_yes);
    if (second != NULL) StrCopy(PromptState.lines[2], second);
    else StrCopy(PromptState.lines[2], str_no);
    PromptState.kind = PROMPT_YES_NO;
}
