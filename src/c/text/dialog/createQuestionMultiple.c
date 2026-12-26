#include "global.h"
#include "structs/PromptState.h"

void StrCopy(char *dst, const char *src);
void CreateQuestion(const char *question);

void CreateQuestionMultiple(const char *question, const char *first, const char *second, const char *third) {
    CreateQuestion(question);
    if (first != NULL) StrCopy(PromptState.lines[1], first);
    if (second != NULL) StrCopy(PromptState.lines[2], second);
    if (third == NULL) {
        PromptState.kind = PROMPT_TWO_CHOICES;
    } else {
        StrCopy(PromptState.lines[3], third);
        PromptState.kind = PROMPT_THREE_CHOICES;
    }
}
