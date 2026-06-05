# Additional clean files
cmake_minimum_required(VERSION 3.16)

if("${CONFIG}" STREQUAL "" OR "${CONFIG}" STREQUAL "Debug")
  file(REMOVE_RECURSE
  "CMakeFiles/appCarDashboard_CK_autogen.dir/AutogenUsed.txt"
  "CMakeFiles/appCarDashboard_CK_autogen.dir/ParseCache.txt"
  "appCarDashboard_CK_autogen"
  )
endif()
