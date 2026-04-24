file(REMOVE_RECURSE
  "com/suzuki/cluster/Main.qml"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/SuzukiCluster_tooling.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
