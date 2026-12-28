#include "global.h"

void AskYesOrNoQuestion(u32 question) {
    CreateBinaryQuestion(question, 0, 0);
    DrawQuestion();
}
