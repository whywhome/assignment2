@@ Function Header Block
.align  2               @ Code alignment (2^2 bytes boundary)
.syntax unified         @ Use unified ARM and THUMB syntax
.global AliaksandrKazeika1886_a2   @ Expose function name to the linker
.code   16              @ Generate 16-bit THUMB code instructions
.thumb_func             @ Enforce THUMB function execution state
.type   AliaksandrKazeika1886_a2, %function   @ Define symbol type

@ Function Declaration : int AliaksandrKazeika1886_a2 (int num, int wait)
@ Input:   R0 = num (Total cycle repetitions)
@          R1 = wait (Delay factor for busy_delay)
@ Returns: R0 = Total count of BSP_LED_Toggle executions
AliaksandrKazeika1886_a2:
    @ Preserve scratch registers and Link Register on stack
    push {r4, r5, r6, r7, lr}

    mov r4, r0          @ R4 = num loop counter
    mov r5, r1          @ R5 = wait delay parameter
    mov r6, #0          @ R6 = total toggle counter (return value)

OuterLoop:
    cmp r4, #0          @ Check if outer loop counter reached zero
    beq EndAssignment   @ Exit routine if outer loop completes
    
    mov r7, #0          @ R7 = LED index counter (0 to 7)

InnerLoop:
    cmp r7, #8          @ Check if all 8 board LEDs have been processed
    beq OuterLoopDecrement @ Proceed to decrement outer sequence

    @ Call BSP_LED_Toggle(uint32_t Led)
    mov r0, r7          @ Pass current LED index as parameter in R0
    bl BSP_LED_Toggle   @ Branch and link to firmware toggle function
    
    add r6, r6, #1      @ Increment total toggle operations counter

    @ Call busy_delay(uint32_t wait)
    mov r0, r5          @ Pass wait parameter value in R0
    bl busy_delay       @ Invoke loop stalling routine

    add r7, r7, #1      @ Move to the next LED index
    b InnerLoop         @ Repeat inner cycle loop

OuterLoopDecrement:
    sub r4, r4, #1      @ Decrement outer repetition counter
    b OuterLoop         @ Process next outer cycle iteration

EndAssignment:
    mov r0, r6          @ Load total toggle counter into R0 for output
    pop {r4, r5, r6, r7, pc} @ Restore registers and pop LR directly into PC

.size   AliaksandrKazeika1886_a2, .-AliaksandrKazeika1886_a2

@@ Helper Delay Function Block
.align  2
.syntax unified
.global busy_delay
.code   16
.thumb_func
.type   busy_delay, %function

busy_delay:
    @ R0 contains the passed delay value (wait)
delay_loop:
    subs r0, r0, #1       @ Decrement the counter by 1
    bne  delay_loop       @ If result is not zero, continue loop
    bx   lr               @ Return from function

.size   busy_delay, .-busy_delay
