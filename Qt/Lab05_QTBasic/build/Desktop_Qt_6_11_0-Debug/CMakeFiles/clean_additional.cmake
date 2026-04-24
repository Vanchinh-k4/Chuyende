# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appLab05_QTBasic_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appLab05_QTBasic_autogen.dir/ParseCache.txt"
  "appLab05_QTBasic_autogen"
  )
endif()
