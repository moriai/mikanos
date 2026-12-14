TARGET = rpn

CPPFLAGS += -I. -I..
CFLAGS   += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE
CXXFLAGS += -O2 -Wall -g --target=x86_64-elf -ffreestanding -fPIE\
            -fno-exceptions -fno-rtti -std=c++17
LDFLAGS += --entry main -z norelro --image-base 0 --static -pie

.PHONY: all
all: $(TARGET)

rpn: rpn.o ../libmikanos.a Makefile
	ld.lld $(LDFLAGS) -o rpn rpn.o -lc -lc++ -lc++abi ../libmikanos.a

%.o: %.cpp Makefile
	clang++ $(CPPFLAGS) $(CXXFLAGS) -c $< -o $@

.PHONY: clean distclean
clean distclean:
	-rm -f $(TARGET) *.o
