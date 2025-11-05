cmake_minimum_required(VERSION 3.16)

project(EmuxOS VERSION 0.0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

find_package(Qt5 REQUIRED COMPONENTS
    Core
    Gui
    Quick
    Qml
)

include_directories(${CMAKE_CURRENT_SOURCE_DIR}/src)

set(SOURCES
    src/main.cpp
    src/Application.cpp
)

set(HEADERS
    src/Application.h
)

set(RESOURCES
    resources.qrc
)

add_executable(emuxos ${SOURCES} ${HEADERS} ${RESOURCES})

target_link_libraries(emuxos
    Qt5::Core
    Qt5::Gui
    Qt5::Quick
    Qt5::Qml
)
