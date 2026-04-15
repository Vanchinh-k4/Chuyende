import QtQuick 2.15
import QtQuick.Window 2.15

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("World")


    // Rectangle{
    //     id:btn1
    //     width: 200
    //     height: 100
    //     color: "red"
    //     x: 200
    //     y: 200
    //     visible: true
    //     radius: 10

    //     Rectangle{
    //         id: ptn1
    //         width: 100
    //         height: 90
    //         radius: 10

    //         color: "blue"
    //     }

    //     MouseArea{
    //         anchors.fill: parent
    //         property int i: 0

    //         onClicked:{
    //             i++;

    //             if(i == 1){
    //                 ptn1.x = btn1.width/2
    //                  console.log("ON")

    //             }else if(i == 2){
    //                 i = 0;
    //                 ptn1.x = 0
    //                  console.log("OFF")

    //             }
    //         }
    //     }

        // Text {
        //     id: txt1
        //     text: qsTr("BUTTON")
        //     width: 200
        //     color: "blue"
        //     font.pixelSize: 40
        // }

        // TextInput{
        //     id: ti
        //     width: 200
        //     height: 200
        //     color: "black"
        // }

        // TextEdit{
        //     id: tx
        //     width: 200
        //     height: 200

        // }
    // }



    Rectangle{
        id: bgi1
        width: 300
        height: 300
        color: "black"

        Image {
            id: img1
            source: "./img/Speedometer.png"
            anchors.fill: parent
        }

        MouseArea{
            anchors.fill: parent

            property int i: 0

            onClicked:{
                i++;

                if(i == 1){
                    img1.source = "./img/Tacometer.png"
                     console.log("ON")

                }else if(i == 2){
                    i = 0;
                   img1.source = "./img/Speedometer.png"
                     console.log("OFF")

                }
            }


        }


    }

    Rectangle{
        id: bgi2
        width: 300
        height: 300
        color: "black"
        x: bgi1.width

        Image {
            id: img2
            source: "./img/Tacometer.png"
            anchors.fill: parent
        }
    }

}



