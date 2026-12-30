# XCALC 3.0.5 - Qt6 port
# CMake build file (standard build system for Qt6)
cmake_minimum_required(VERSION 3.16)

project(xcalc VERSION 3.0.5 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Widgets)

qt_add_executable(xcalc
    xcalc.cpp
    aschar.cpp
    qengine.cpp
    xcalcwindow.cpp
    convert.cpp
    register.cpp
    util.cpp
    xcalcapp.cpp
    xcalcconfig.cpp
    profile.cpp
    xcalcmain.cpp
    xcalcutil.cpp
    xcalcwindow.h
    aschar.h
    qengine.h
    xcalc.h
    xcalcrc.h
    register.h
    typedef.h
    xcalcconfig.h
    profile.h
    util.h
    xcalcutil.h
    xcalcconfig.ui
)

set_target_properties(xcalc PROPERTIES
    WIN32_EXECUTABLE TRUE
    MACOSX_BUNDLE TRUE
)

target_link_libraries(xcalc PRIVATE Qt6::Widgets)
