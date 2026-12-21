// Say program, Similar to echo.

#include <stdio.h>

int main(int argc, char *argv[]) {
  for (int i = 1; i < argc; i++) {
    printf("%s", argv[i]);
    if (i != argc - 1) {
      putchar('\n');
    }
  }
  putchar('\n');
  return 0;
}
