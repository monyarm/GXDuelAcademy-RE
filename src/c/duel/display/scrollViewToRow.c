#include "global.h"
#include "structs/FieldView.h"

/* starts scrolling to the part of the field with a row of zones; 0 if it is in view already */
u32 ScrollViewToRow(u8 row) {
    u32 view = 0;

    switch (row) {
        case 0:
        case 1:
            if (FieldView.view != FIELD_VIEW_LOWER) view = FIELD_VIEW_LOWER;
            break;
        case 2:
            if (FieldView.view == FIELD_VIEW_UPPER) view = FIELD_VIEW_MIDDLE;
            break;
        case 3:
            if (FieldView.view == FIELD_VIEW_LOWER) view = FIELD_VIEW_MIDDLE;
            break;
        case 4:
        case 5:
            if (FieldView.view != FIELD_VIEW_UPPER) view = FIELD_VIEW_UPPER;
            break;
    }
    if (view != 0) FieldView.moving = 1;
    return view;
}
