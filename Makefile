all:	pedump

CPPFLAGS = -fpermissive -Wno-write-strings -Wno-format

LDFLAGS = -lstdc++

CPPS = coffsymboltable.cpp COMMON.cpp CVSymbols.CPP DBGDUMP.cpp EXEDUMP.cpp LIBDUMP.cpp OBJDUMP.cpp PEDUMP.cpp resdump.cpp romimage.cpp symboltablesupport.cpp
OBJS = $(CPPS:.cpp=.o)

clean:
	rm -f *.o

install:
	mkdir -p $(DESTDIR)$(PREFIX)/bin
	install -m 755 pedump $(DESTDIR)$(PREFIX)/bin

pedump:	$(OBJS)
	g++ -o pedump $(OBJS) $(LDFLAGS)

