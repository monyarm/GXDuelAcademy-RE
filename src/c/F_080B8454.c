#include "global.h"
#include "structs/CardListData.h"
#include "structs/CardListScreen.h"

u16 IsDeckEditorList(void);

u16 F_080B8454(void) {
    struct CardListData *data = &CardListData;

    switch (data->unk_E188_11) {
        default:
            return 0;
        case 1:
            if (CardListScreen.unk_180C_5 != 3 || (&data->unk_0[data->unk_E188_15])->unk_70BC_0 != 1)
                return 0;
            return 1;
        case 5:
            return IsDeckEditorList();
    }
}
