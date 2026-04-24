file(REMOVE_RECURSE
  "Lab05_QTBasic/Main.qml"
  "Lab05_QTBasic/images.qrc"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/appLab05_QTBasic_tooling.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
