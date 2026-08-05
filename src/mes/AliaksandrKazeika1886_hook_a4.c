#include <stdio.h>
#include "common.h"
#include "stm32f3xx_hal.h"

/* External Assembly Function Declarations */
extern void AliaksandrKazeika1886_a4(int32_t status, int32_t num_to_skip, int32_t direction);
extern void AliaksandrKazeika1886_a4_tick(void);

/* Command handler for Assignment 4 */
void cmd_AliaksandrKazeika1886_a4(int argc)
{
    int32_t status = 0;
    int32_t num_to_skip = 0;
    int32_t direction = 0;

    /* Fetch 3 arguments from minicom CLI */
    fetch_int32_arg(&status);
    fetch_int32_arg(&num_to_skip);
    fetch_int32_arg(&direction);

    /* Pass arguments directly to Assembly function */
    AliaksandrKazeika1886_a4(status, num_to_skip, direction);
}

/* Register command in minicom menu */
ADD_CMD("AliaksandrKazeika1886_a4", cmd_AliaksandrKazeika1886_a4, "Assignment 4: Interrupt driven blinking lights. Usage: AliaksandrKazeika1886_a4 <status> <num_to_skip> <direction>")

/* HAL_IncTick() is __weak in the driver; overriding it here fires our A4
 * tick logic on every SysTick interrupt without touching main.c or mycode.s.
 * uwTick is internal/static to the HAL driver file, so we don't touch it -
 * our own asm code keeps its own skip counter for timing. */
void HAL_IncTick(void)
{
    AliaksandrKazeika1886_a4_tick();
}