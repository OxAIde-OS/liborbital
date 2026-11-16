HOST?=
CARGO?=cargo
prefix?=/usr
SO_VERSION?=0

ifneq ($(HOST),)
    TARGET_FLAG:=--target $(HOST)
    BUILD_DIR:=target/$(HOST)/release
else
    TARGET_FLAG:=
    BUILD_DIR:=target/release
endif

.PHONY: all install

all:
	$(CARGO) build --release --locked $(TARGET_FLAG)

install:
	mkdir -pv "$(DESTDIR)$(prefix)/include"
	mkdir -pv "$(DESTDIR)$(prefix)/lib/pkgconfig"
	cp -v "include/orbital.h" "$(DESTDIR)$(prefix)/include"
	if [ -f "$(BUILD_DIR)/liborbital.so" ]; then \
		cp -v "$(BUILD_DIR)/liborbital.so" "$(DESTDIR)$(prefix)/lib/liborbital.so.$(SO_VERSION)"; \
		ln -sfv "liborbital.so.$(SO_VERSION)" "$(DESTDIR)$(prefix)/lib/liborbital.so"; \
	else \
		cp -v "$(BUILD_DIR)/liborbital.a" "$(DESTDIR)$(prefix)/lib/"; \
	fi
	cp -v "orbital.pc" "$(DESTDIR)$(prefix)/lib/pkgconfig/"
