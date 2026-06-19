.code   16              @ 16bit THUMB code
.text                   @ Code section
.align  2               @ Code alignment
.syntax unified         @ Unified ARM + THUMB instructions

.global AliaksandrKazeika1886_string_test
.thumb_func
.type   AliaksandrKazeika1886_string_test, %function

AliaksandrKazeika1886_string_test:

StringLoop:
    ldrb r1, [r0]                    @ Загружаем текущий символ (1 байт) в r1 из адреса в r0
    cmp r1, #0                       @ Проверяем, равен ли символ нулю (конец строки)
    beq OutLabel                     @ Если это 0, выходим из цикла
    
    add r0, r0, #1                   @ Сдвигаем указатель r0 на следующий байт
    b StringLoop                     @ Прыгаем обратно в начало цикла

OutLabel:
    bx lr                            @ Возвращаемся обратно в Си-код
    
.size   AliaksandrKazeika1886_string_test, .-AliaksandrKazeika1886_string_test
.end