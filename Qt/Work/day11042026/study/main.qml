import QtQuick 2.15
import QtQuick.Window 2.15
import "./Common"

Window {
    id: root
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    // Rectangle{
    //     id: rec1
    //     width: 400
    //     height: 400
    //     color: "black"

    //     Text {
    //         id: txt
    //         text: qsTr("OFF")
    //         color: "#FFFFFF"
    //     }

    //     // Image {
    //     //     id: img1
    //     //     source: "./img/Speedometer.png"

    //     //     anchors.fill: parent
    //     // }

    //     MouseArea{
    //         anchors.fill: rec1

    //         property int count: 0

    //         onClicked:{
    //             count++;
    //             if(count == 1){
    //                 rec1.color = "red";
    //                 txt.text = "ON";
    //             }else {
    //                 count = 0;
    //                 rec1.color = "black";
    //                 txt.text = "OFF";
    //             }

    //             console.log("COUNT: ", count);

    //         }
    //     }
    // }


    Button{
        id: btnCm
        widthBtn: 100
        heightBtn: 50
        colorBtn: "yellow"

        onClicked:{
            console.log("BTN MAIN")
        }
    }
}



