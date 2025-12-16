PREFIX ?= /usr/local
BINDIR ?= $(PREFIX)/bin

TARGET = iaxflood

$(TARGET): $(TARGET).c
	gcc $(TARGET).c -o $(TARGET)

install: $(TARGET)
	mkdir -p $(DESTDIR)$(BINDIR)
	install -m 0755 $(TARGET) $(DESTDIR)$(BINDIR)/$(TARGET)

uninstall:
	rm -f $(DESTDIR)$(BINDIR)/$(TARGET)

clean:
	rm -f $(TARGET)
