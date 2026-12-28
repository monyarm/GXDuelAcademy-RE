#include "global.h"
#include "strings/system_string.h"
#include "structs/PromptState.h"

void DrawQuestion(const u8 *refused_answer, u32 unused, const enum PromptKind *kind);

void AskSelectType(u8 refused_answer) {
    CreateQuestion(str_select_type);
    PromptState.kind = PROMPT_TYPE;
    PromptState.refused_answer = refused_answer;
    DrawQuestion(&PromptState.refused_answer, 2066, &PromptState.kind);
}
