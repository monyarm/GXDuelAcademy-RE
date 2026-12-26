#ifndef GAME_DEBUG_H
#define GAME_DEBUG_H

void AgbAssert(const char *file, u32 line, const char *expression, u32 stop);
/* an assertion of the constant 0: `file` is the label of the source's name, followed by the "0" */
#define ASSERT_FAILED(file, line) AgbAssert(file, line, file##_1, 1)
/* an assertion of the source `file` with its line there, and which of the file's texts (from 1) it is */
#define ASSERT_LINE(file, line, text, condition) \
    if (!(condition)) AgbAssert(file, line, file##_##text, 1)
void DebugPrintf(const char *format, ...);

#endif
