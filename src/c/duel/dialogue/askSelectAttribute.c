#include "global.h"
#include "strings/system_string.h"
#include "structs/PromptState.h"

void AskSelectAttribute(u8 a0) {
    CreateQuestion(&str_select_attribute);
    PromptState.unk_801 = 6;
    PromptState.unk_812 = a0;
    DrawQuestion((u32)&PromptState + 2066, 2066, (u32)&PromptState + 2049);
}
