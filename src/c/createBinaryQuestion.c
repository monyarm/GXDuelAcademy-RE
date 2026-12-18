#include "global.h"
#include "structs/PromptState.h"

extern u32 UnkRam_02027AD1;
extern u32 UnkRam_02027CD1;
extern u32 str_no;
extern u32 str_yes;

void CreateBinaryQuestion(u32 a0, u32 a1, u32 a2) {
    CreateQuestion(a0);
    if (a1 != 0) {
        F_080E1E08(&UnkRam_02027AD1, a1);
    } else {
        F_080E1E08(&UnkRam_02027AD1, &str_yes);
    }
    if (a2 != 0) {
        F_080E1E08(&UnkRam_02027CD1, a2);
    } else {
        F_080E1E08(&UnkRam_02027CD1, &str_no);
    }
    PromptState.unk_801 = 1;
    return;
}
