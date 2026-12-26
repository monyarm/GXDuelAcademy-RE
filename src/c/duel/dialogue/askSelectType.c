#include "global.h"
#include "strings/system_string.h"
#include "structs/PromptState.h"

void AskSelectType(u8 a0) {
    CreateQuestion(str_select_type);
    PromptState.kind = PROMPT_TYPE;
    PromptState.refused_answer = a0;
    DrawQuestion((u32)&PromptState + 2066, 2066, (u32)&PromptState + 2049);
}
