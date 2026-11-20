# Build all Yaxser BOFs for bof-yaxser.
# Requires: x86_64-w64-mingw32-gcc / g++, i686-w64-mingw32-gcc / g++ (MinGW-w64)
#
# Upstreams (both from https://github.com/Yaxser/CobaltStrike-BOF, pinned by
# UPSTREAM.yaml at commit 8a2b2f02d245d99306a2e15de9d520ef143883ff):
#   dcom_shellwindows       — DCOM Lateral Movement/BOF-IShellWindows-DCOM.c (C,  x64 + x86)
#   wmi_event_subscription  — WMI Lateral Movement/WMI-EventSub.cpp         (C++, x64 + x86)

CC_x64  := x86_64-w64-mingw32-gcc
CC_x86  := i686-w64-mingw32-gcc
CXX_x64 := x86_64-w64-mingw32-g++
CXX_x86 := i686-w64-mingw32-g++
OUTBASE := pack/module_source/bof

.PHONY: all clean list dcom_shellwindows wmi_event_subscription

all: dcom_shellwindows wmi_event_subscription
	@echo "Done. All Yaxser BOFs built."

# --- Yaxser/CobaltStrike-BOF : DCOM Lateral Movement (ShellWindows DCOM) ---
dcom_shellwindows:
	@echo "Building dcom_shellwindows"
	@mkdir -p $(OUTBASE)/lateral_movement/dcom_shellwindows
	$(CC_x64) -o $(OUTBASE)/lateral_movement/dcom_shellwindows/dcom_shellwindows.x64.o \
		-c src/dcom_shellwindows/BOF-IShellWindows-DCOM.c -w
	$(CC_x86) -o $(OUTBASE)/lateral_movement/dcom_shellwindows/dcom_shellwindows.x86.o \
		-c src/dcom_shellwindows/BOF-IShellWindows-DCOM.c -w

# --- Yaxser/CobaltStrike-BOF : WMI Lateral Movement (EventSub) ---
wmi_event_subscription:
	@echo "Building wmi_event_subscription"
	@mkdir -p $(OUTBASE)/persistence/wmi_event_subscription
	$(CXX_x64) -o $(OUTBASE)/persistence/wmi_event_subscription/wmi_event_subscription.x64.o \
		-c src/wmi_event_subscription/WMI-EventSub.cpp -w
	$(CXX_x86) -o $(OUTBASE)/persistence/wmi_event_subscription/wmi_event_subscription.x86.o \
		-c src/wmi_event_subscription/WMI-EventSub.cpp -w

clean:
	@if [ -d $(OUTBASE) ]; then find $(OUTBASE) -name '*.o' -delete; fi
	@echo "Cleaned."

list:
	@for d in src/*/; do echo $$(basename $$d); done
