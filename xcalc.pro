# XCALC 3.0.5 - qmake project file (Qt6 port)
# Alternative to CMakeLists.txt - works with Qt Creator and qmake.
QT += core gui widgets
CONFIG += c++17
TARGET = xcalc
TEMPLATE = app

# x87 precision (80 bit) for 32-bit GCC builds only.
# On 64-bit, long double already uses x87; MSVC/minGW64 ignore this.
*-g++* {
    !contains(QMAKE_HOST.arch, x86_64) {
        QMAKE_CXXFLAGS += -mfpmath=387
    }
}

SOURCES += xcalc.cpp \
 aschar.cpp \
 qengine.cpp \
 xcalcwindow.cpp \
 convert.cpp \
 register.cpp \
 util.cpp \
 xcalcapp.cpp \
 xcalcconfig.cpp \
 profile.cpp \
 xcalcmain.cpp \
 xcalcutil.cpp

HEADERS += xcalcwindow.h \
 aschar.h \
 qengine.h \
 xcalc.h \
 xcalcrc.h \
 register.h \
 typedef.h \
 xcalcconfig.h \
 profile.h \
 util.h \
 xcalcutil.h

FORMS += xcalcconfig.ui
OTHER_FILES += copying.txt versions.txt
CONFIG += warn_on
