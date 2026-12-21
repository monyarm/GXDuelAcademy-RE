#include "global.h"
#include "structs/Duelist.h"

/* old_agbcc emits the Duelist base and 0x562E as two pool words for a struct
   member; pointer arithmetic folds them into one. The address is
   TargetSelect.unk_1E. */
struct DuelistOverlay
{
    u8 pad[0x562E];
    u8 target_select_unk_1E;
};

u8 ConditionMakiu(void) {
    struct DuelistOverlay *args = (struct DuelistOverlay *)&Duelist;
    if ((args->target_select_unk_1E & 0x1c) == 8) return 1;
    return 0;
}
