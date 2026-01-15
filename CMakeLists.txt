cmake_minimum_required(VERSION 3.10)
project(AxClient)

set(CMAKE_CXX_STANDARD 17)

# Include Directories
include_directories(${CMAKE_SOURCE_DIR}/libs/json/include)

# Source Files
file(GLOB SOURCES "src/*.cpp")

# Create Executable (WIN32 = no console window by default)
add_executable(AxClient WIN32 ${SOURCES})

# Static Runtime (Link MSVC runtime statically so users don't need VC Redist)
if(MSVC)
    set_property(TARGET AxClient PROPERTY MSVC_RUNTIME_LIBRARY "MultiThreaded$<$<CONFIG:Debug>:Debug>")
    # Fallback for older CMake
    string(REGEX REPLACE "/MD" "/MT" CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE}")
    string(REGEX REPLACE "/MDd" "/MTd" CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG}")
endif()

# Link Windows Libraries
# winhttp is required for WebSocket
target_link_libraries(AxClient gdiplus shlwapi user32 ws2_32 crypt32 winhttp)
