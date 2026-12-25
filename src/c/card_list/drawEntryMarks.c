#include "global.h"
#include "structs/CardListParams.h"

void DrawEntryNumbers(void);
void DrawChosenMarks(void);

void DrawEntryMarks(void) {
    switch ((s32)CardListParams.purpose) {
        case LIST_PUT_IN_ORDER:
            DrawEntryNumbers();
            break;
        case LIST_SHOWN:
        case LIST_ADD_COUNTERS:
        case LIST_REMOVE_COUNTERS:
            break;
        default:
            if (CardListParams.chosen_count != 0) DrawChosenMarks();
            break;
    }
}
