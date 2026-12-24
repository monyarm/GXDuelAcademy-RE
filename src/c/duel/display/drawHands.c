#include "global.h"
#include "structs/DuelFieldState.h"
#include "structs/FieldView.h"

void DrawHandLayout0(u32 player);
void DrawHandLayout1(u32 player);
void DrawHandLayout2(u32 player);

void DrawHands(void) {
    switch ((s32)DuelFieldState.layout) {
        case 0:
            DrawHandLayout0(0);
            DrawHandLayout0(1);
            break;
        case 1:
            DrawHandLayout1(0);
            DrawHandLayout1(1);
            break;
        case 2:
            if (FieldView.scroll > 48) DrawHandLayout2(0);
            if (FieldView.scroll <= 47) DrawHandLayout2(1);
            break;
    }
}
