set(SHADERMAKE_BIN_OUTPUT_PATH "${CMAKE_RUNTIME_OUTPUT_DIRECTORY}" CACHE STRING "")

find_package(glm REQUIRED)
if (TARGET glm::glm-header-only)
    set_target_properties(glm::glm-header-only PROPERTIES IMPORTED_GLOBAL TRUE)
else()
    set_target_properties(glm::glm PROPERTIES IMPORTED_GLOBAL TRUE)
    add_library(glm::glm-header-only ALIAS glm::glm)
endif()

find_package(xxHash REQUIRED)
set_target_properties(xxHash::xxhash PROPERTIES IMPORTED_GLOBAL TRUE)

find_path(LZ4_INCLUDE_DIR lz4.h REQUIRED)
find_library(LZ4_LIBRARY lz4 REQUIRED)
add_library(lz4 UNKNOWN IMPORTED GLOBAL)
set_target_properties(lz4 PROPERTIES
    IMPORTED_LOCATION "${LZ4_LIBRARY}"
    INTERFACE_INCLUDE_DIRECTORIES "${LZ4_INCLUDE_DIR}"
)

find_path(STB_INCLUDE_DIR stb_image.h PATH_SUFFIXES stb REQUIRED)
add_library(stb_lib INTERFACE IMPORTED GLOBAL)
set_target_properties(stb_lib PROPERTIES
    INTERFACE_INCLUDE_DIRECTORIES "${STB_INCLUDE_DIR}"
)

if (NOT TARGET ShaderMake)
    add_subdirectory("ShaderMake")
endif()
