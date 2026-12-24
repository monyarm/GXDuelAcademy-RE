#include "global.h"
#include "structs/FieldView.h"

/* the vertical blank callback of field layout 2 */
void SetFieldViewScroll(void) {
    REG_BG1VOFS = FieldView.scroll;
    REG_BG2VOFS = FieldView.scroll;
}
