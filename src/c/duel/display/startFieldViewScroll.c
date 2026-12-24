#include "global.h"
#include "structs/FieldView.h"

void StartFieldViewScroll(void) {
    u32 moving = 0;

    switch (FieldView.scroll) {
        case 80:
            if (FieldView.view != FIELD_VIEW_LOWER) moving = 1;
            break;
        case 48:
            if (FieldView.view != FIELD_VIEW_MIDDLE) moving = 1;
            break;
        case 0:
            if (FieldView.view != FIELD_VIEW_UPPER) moving = 1;
            break;
    }
    FieldView.moving = moving;
}
