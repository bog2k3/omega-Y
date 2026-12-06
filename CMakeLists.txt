# Specify the minimum version for CMake
cmake_minimum_required(VERSION 3.5)

###### SET YOUR PROJECT'S NAME HERE #######
SET(PROJECT_NAME "Omega-Y")

# Project's name
project(${PROJECT_NAME})

# Set the output folder where your program will be created
#set(CMAKE_BINARY_DIR ${CMAKE_SOURCE_DIR}/bin)

# The following folder will be included
include_directories("boglfw/include")
link_directories("boglfw/build/dist/lib")
if (WIN32)
	link_directories("C:/mingw64/lib")
	include_directories("C:/mingw64/include" "C:/mingw64/include/bullet")
	set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} -D__WIN32__  -mthreads")
else()
	link_directories("/usr/lib" "/usr/local/lib" "/usr/lib/x86_64-linux-gnu")
	include_directories("/usr/include" "/usr/local/include" "/usr/include/bullet")
endif()

add_subdirectory(boglfw)

# add sources
file(GLOB_RECURSE sources	src/*.h)
file(GLOB_RECURSE sources 	src/*.cpp)

file( GLOB_RECURSE dataFiles	boglfw/data/*.* )

add_executable(${PROJECT_NAME} ${sources})

#add libraries
target_link_libraries(${PROJECT_NAME} PUBLIC boglfw png BulletDynamics BulletCollision LinearMath)
if (WIN32)
	target_link_libraries(${PROJECT_NAME} PUBLIC glfw3 ws2_32 wsock32 opengl32)
else()
	target_link_libraries(${PROJECT_NAME} PUBLIC glfw pthread GL)
endif()

# add explicit dependency on boglfw library to force the target to be re-linked when the library is changed.
# for some reason CMake doesn't do this automatically even though we do depend on the library.
set_property(TARGET ${PROJECT_NAME} PROPERTY LINK_DEPENDS ${CMAKE_SOURCE_DIR}/boglfw/build/dist/lib/libboglfw.a)

set_property(TARGET ${PROJECT_NAME} PROPERTY CXX_STANDARD 14)
target_compile_options(${PROJECT_NAME} PUBLIC -Wall -Werror=return-type -std=c++14 -march=x86-64 -fPIC -DGLM_FORCE_RADIANS -DWITH_GLFW)

# add this flag to enable profiling with perfMarkers
# target_compile_options(${PROJECT_NAME} PUBLIC -DENABLE_PERF_MARKERS)

set(CMAKE_CXX_FLAGS_DEBUG "${CMAKE_CXX_FLAGS_DEBUG} -DDEBUG")
# set(CMAKE_CXX_FLAGS_RELEASE "${CMAKE_CXX_FLAGS_RELEASE} -g") # enable debug symbols in release build

	# copy data files from the framework
ADD_CUSTOM_TARGET(doAlways ALL
	SOURCES "${dataFiles}"
	COMMAND ${CMAKE_COMMAND} -E copy_directory ${CMAKE_SOURCE_DIR}/boglfw/data ${CMAKE_SOURCE_DIR}/data
)
