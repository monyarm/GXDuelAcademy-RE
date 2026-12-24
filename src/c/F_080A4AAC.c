#include "global.h"
#include "structs/SysState.h"
#include "structs/Unk1DC.h"

u16 GetExamChoiceX(u32);

void F_080A4AAC(u32 a0) {
    struct Unk1DC *screen = SysState.unk_1DC;

    screen->unk_4C8 = screen->unk_4C4;
    screen->unk_4CA = screen->unk_4C6;
    screen->unk_4CC = GetExamChoiceX(a0);
    screen->unk_4CE = 90;
    screen->unk_4D2 = 10;
    screen->unk_4D0 = 10;
    screen->unk_544_2 = 1;
}
