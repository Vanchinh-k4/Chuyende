# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appLab07_ModelView_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appLab07_ModelView_autogen.dir/ParseCache.txt"
  "appLab07_ModelView_autogen"
  )
endif()
