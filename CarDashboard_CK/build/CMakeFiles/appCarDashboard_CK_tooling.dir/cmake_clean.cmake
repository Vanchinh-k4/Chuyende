file(REMOVE_RECURSE
  "CarDashboard_CK/Cluster/ClusterWindow.qml"
  "CarDashboard_CK/Common/QBadge.qml"
  "CarDashboard_CK/Common/QButton.qml"
  "CarDashboard_CK/Common/QIndicator.qml"
  "CarDashboard_CK/Common/QLedIndicator.qml"
  "CarDashboard_CK/Common/QPanel.qml"
  "CarDashboard_CK/Common/QSlider.qml"
  "CarDashboard_CK/HMI/ActiveCallOverlay.qml"
  "CarDashboard_CK/HMI/CallPopup.qml"
  "CarDashboard_CK/HMI/HMISideButton.qml"
  "CarDashboard_CK/HMI/HMIWindow.qml"
  "CarDashboard_CK/HMI/MessagePopupStack.qml"
  "CarDashboard_CK/Main.qml"
)

# Per-language clean rules from dependency scanning.
foreach(lang )
  include(CMakeFiles/appCarDashboard_CK_tooling.dir/cmake_clean_${lang}.cmake OPTIONAL)
endforeach()
