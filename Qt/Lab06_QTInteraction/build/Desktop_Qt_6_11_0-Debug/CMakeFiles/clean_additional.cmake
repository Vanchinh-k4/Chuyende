# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appLab06_QTInteraction_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appLab06_QTInteraction_autogen.dir/ParseCache.txt"
  "appLab06_QTInteraction_autogen"
  )
endif()
