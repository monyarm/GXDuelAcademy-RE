#include "global.h"
#include "structs/CardListScreen.h"

void DrawListCursorBar(u16 rows);
void DrawHalfListCursorBar(u16 rows);

void DrawCursorBar(u16 rows) {
    if (CardListScreen.view == LIST_VIEW_HALVES) DrawHalfListCursorBar(rows);
    else DrawListCursorBar(rows);
}
