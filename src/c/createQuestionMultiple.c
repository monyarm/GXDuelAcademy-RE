#include "global.h"
#include "structs/PromptState.h"

extern u32 UnkRam_02027AD1;
extern u32 UnkRam_02027CD1;
extern u32 UnkRam_02027ED1;

struct Elem0
{
    u8 field_0;
    u8 _pad0[3];
};
void CreateQuestionMultiple(u32 a0, u32 a1, u32 a2, u32 a3) {
    CreateQuestion(a0);
    if (a1 != 0) F_080E1E08(&UnkRam_02027AD1, a1);
    if (a2 != 0) F_080E1E08(&UnkRam_02027CD1, a2);
    if (a3 == 0) {
        PromptState.unk_801 = 2;
    } else {
        F_080E1E08(&UnkRam_02027ED1, a3);
        ((struct Elem0 *)&UnkRam_02027ED1)[128].field_0 = 3;
    }
}
