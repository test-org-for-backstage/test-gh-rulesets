# Doxygen configuration for CMake
# This module finds Doxygen and creates a custom target for generating documentation

find_package(Doxygen)

if(DOXYGEN_FOUND)
    # Set project version (use from project if available, otherwise default)
    if(NOT DEFINED PROJECT_VERSION OR PROJECT_VERSION STREQUAL "")
        set(PROJECT_VERSION "1.0.0")
    endif()

    # Set project brief description
    set(PROJECT_BRIEF "Est qui similique e")

    # Set input and output files
    set(DOXYGEN_DIR ${CMAKE_CURRENT_SOURCE_DIR}/../doxygen)
    set(DOXYGEN_IN ${CMAKE_CURRENT_SOURCE_DIR}/../Doxyfile.in)
    set(DOXYGEN_OUT ${CMAKE_BINARY_DIR}/Doxyfile)
    set(DOXYGEN_OUTPUT_DIR ${CMAKE_BINARY_DIR}/docs)
    # Scan the source directory including Core subdirectories
    set(DOXYGEN_INPUT_DIRS "${CMAKE_CURRENT_SOURCE_DIR}/Core ${CMAKE_CURRENT_SOURCE_DIR}")

    # Theme (doxygen-awesome vendor files + Eaton branding)
    set(DOXYGEN_AWESOME_CSS ${DOXYGEN_DIR}/doxygen-awesome-css/doxygen-awesome.css)
    set(DOXYGEN_EATON_CSS ${DOXYGEN_DIR}/eaton-doxygen.css)
    set(DOXYGEN_HEADER_HTML ${DOXYGEN_DIR}/header.html)
    set(DOXYGEN_DARKMODE_JS ${DOXYGEN_DIR}/doxygen-awesome-css/doxygen-awesome-darkmode-toggle.js)
    set(DOXYGEN_MAINPAGE ${DOXYGEN_DIR}/mainpage.dox)

    # Verify Doxyfile.in exists
    if(NOT EXISTS ${DOXYGEN_IN})
        message(WARNING "Doxyfile.in not found at ${DOXYGEN_IN}")
        return()
    endif()

    # Configure the file with CMake variables
    configure_file(${DOXYGEN_IN} ${DOXYGEN_OUT} @ONLY)
    message(STATUS "Doxygen configured")

    # Create custom target for building documentation
    add_custom_target(doxygen
        COMMAND ${DOXYGEN_EXECUTABLE} ${DOXYGEN_OUT}
        WORKING_DIRECTORY ${CMAKE_BINARY_DIR}
        COMMENT "Generating API documentation with Doxygen"
        VERBATIM
    )

    message(STATUS "Added 'doxygen' target. Run 'cmake --build . --target doxygen' to generate documentation")
else()
    message(WARNING "Doxygen not found. Documentation generation will not be available.")
endif()
