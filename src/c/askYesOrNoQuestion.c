#include "global.h"

void AskYesOrNoQuestion(u32 a0) {
    CreateBinaryQuestion(a0, 0, 0);
    DrawQuestion();
}
