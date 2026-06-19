#include <stdio.h>
#include <stdint.h>
#include <ctype.h>
#include "common.h"

// Прототип ассемблерной функции
int AliaksandrKazeika1886_string_test(char *p); 

void AliaksandrKazeika1886_StringTest(int action)
{
  if(action==CMD_SHORT_HELP) return;
  if(action==CMD_LONG_HELP) {
    printf("String Test\n\n"
	   "This command tests new string function by AliaksandrKazeika1886\n"
	   );
    return;
  }
  int fetch_status;
  char *destptr;
  
  fetch_status = fetch_string_arg(&destptr);
  if (fetch_status) {
    // Дефолтная логика, если аргумент пустой
    return;
  }
  
  printf("string_test returned: %d\n", AliaksandrKazeika1886_string_test(destptr) );
}

// ВНИМАНИЕ: Здесь в конце макроса НЕ должно быть точки с запятой!
ADD_CMD("AliaksandrKazeika1886_string", AliaksandrKazeika1886_StringTest, "Test the new string function")