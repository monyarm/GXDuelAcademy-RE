#include "global.h"

#define WORDS_ON_PAGE 12
#define WORD_COUNT    120

extern const char *const name_entry_words[];

/* list: the page - 6 */
const char *GetNameEntryWord(u16 list, u16 place) {
    u32 word = (u16)(list * WORDS_ON_PAGE + place);
    u32 count = WORD_COUNT;

    if (word >= count) return NULL;
    return name_entry_words[word];
}
