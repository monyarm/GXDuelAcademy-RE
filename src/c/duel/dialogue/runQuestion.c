#include "global.h"
#include "structs/PromptState.h"

void DrawQuestionSprites(void);
s32 HandleQuestionInput(void);

s32 RunQuestion(void) {
    s32 v;
    DrawQuestionSprites();
    v = PromptState.kind;
    if (v > 6) return 0;
    if (v < 0) return 0;
    return (u16)HandleQuestionInput();
}
