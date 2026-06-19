#include <stdio.h>
#include <stdint.h>
#include <ctype.h>
#include "common.h"


int AliaksandrKazeika1886_a2(int num, int wait); 


void _AliaksandrKazeika1886_Assignment2(int action)
{
  if(action==CMD_SHORT_HELP) return;
  if(action==CMD_LONG_HELP) {
    printf("Assignment 2\n\n"
	   "This command triggers assignment 2 by AliaksandrKazeika1886\n"
	   );
    return;
  }
  
  uint32_t count_input;
  uint32_t delay_input;
  int fetch_status;
  
 
  fetch_status = fetch_uint32_arg(&count_input);
  if(fetch_status) {
    count_input = 5;
  }
  
  fetch_status = fetch_uint32_arg(&delay_input);
  if(fetch_status) {
    delay_input = 0xFFFFEF; // Default delay value
  }
  

  printf("AliaksandrKazeika1886_a2 returned: %d\n", AliaksandrKazeika1886_a2(count_input, delay_input));
}


ADD_CMD("AliaksandrKazeika1886_a2", _AliaksandrKazeika1886_Assignment2, "Assignment 2")