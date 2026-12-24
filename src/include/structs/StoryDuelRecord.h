#ifndef STORY_DUEL_RECORD_H
#define STORY_DUEL_RECORD_H

/* A debug-menu story duel (ROM debug_story_duels; tools/format_debug_menu.py, debug_menu.json) */
struct StoryDuelRecord
{
    u16 id;
    char title[0x202]; /* Shift-JIS, zero-padded */
};
ASSERT_SIZE(StoryDuelRecord, 0x204);

extern const struct StoryDuelRecord debug_story_duels[];

#endif
