#include "mikanos.hpp"
#include <cstring>
#include <cstdlib>
#include <cstdio>

int stack_ptr;
long stack[100];

long Pop() {
  long value = stack[stack_ptr];
  --stack_ptr;
  return value;
}

void Push(long value) {
  ++stack_ptr;
  stack[stack_ptr] = value;
}

extern "C" int main(int argc, char** argv) {
  stack_ptr = -1;
  char buf[100];

  for (int i = 1; i < argc; ++i) {
    if (strcmp(argv[i], "+") == 0) {
      long b = Pop();
      long a = Pop();
      Push(a + b);
    } else if (strcmp(argv[i], "-") == 0) {
      long b = Pop();
      long a = Pop();
      Push(a - b);
    } else {
      long a = atol(argv[i]);
      Push(a);
    }
  }
  if (stack_ptr < 0) {
    return 0;
  }

  long result = Pop();
  sprintf(buf, "Result: %ld\n", result);
  Print(buf);

  return static_cast<int>(result);
}
