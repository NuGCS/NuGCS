import QtQuick

import QGroundControl
import QGroundControl.Controls
import QGroundControl.VideoManager

Item {
    id: root

    property Item pipView
    /// Height the Fly View toolbar covers at the top of the full-size video.
    property real topInset: 0
    /// Width the Fly View's widgets cover at the top right of the full-size video.
    property real rightInset: 0
    property Item pipState: videoPipState
    /// The manager whose video the view shows.
    property VideoManager videoManager: QGroundControl.videoManager
    /// VideoView's camera, which the user has track what they point at.
    property alias camera: videoStreaming.camera

    PipState {
        id:         videoPipState
        pipView:    root.pipView
        isDark:     true

        onStateChanged: {
            if (videoPipState.state !== videoPipState.fullState) {
                root.videoManager.fullScreen = false
            }
        }
    }

    //-- Video Streaming
    VideoView {
        id:                 videoStreaming
        anchors.fill:       parent
        useSmallFont:       root.pipState.state !== root.pipState.fullState
        thermalPipTopInset: root.pipState.state === root.pipState.fullState ? root.topInset : 0
        showTiles:          root.pipState.state === root.pipState.fullState
        tilesRightInset:    root.rightInset
        videoManager:       root.videoManager
        showVideo:          root.videoManager.isStreamSource || root.videoManager.isUvc
        interactive:        root.pipState.state === root.pipState.fullState

        onClicked: (x, y) => {
            if (videoStreaming.showsVehicleVideo) {
                onScreenGimbalController.mouseClicked(x, y)
            }
            cameraTrackingController.mouseClicked(x, y)
        }
        onDragStarted: (x, y) => {
            if (videoStreaming.showsVehicleVideo) {
                onScreenGimbalController.mouseDragStart(x, y)
            }
            cameraTrackingController.mouseDragStart(x, y)
        }
        onDragMoved: (x, y) => {
            onScreenGimbalController.mouseDragPositionChanged(x, y)
            cameraTrackingController.mouseDragPositionChanged(x, y)
        }
        onDragEnded: (x, y) => {
            onScreenGimbalController.mouseDragEnd()
            cameraTrackingController.mouseDragEnd(x, y)
        }
    }

    property bool showHud: true

    Item {
        id: hud
        objectName: "nugcsVideoHud"
        anchors.fill: parent
        readonly property var v: QGroundControl.multiVehicleManager.activeVehicle
        readonly property bool live: !!v && !v.vehicleLinkManager.communicationLost
        visible: root.showHud && root.pipState.state === root.pipState.fullState && width > 340 && height > 220 && !!v
        function reading(f, digits) {
            return f && Number.isFinite(f.value) ? f.value.toFixed(digits) + " " + f.units : "—"
        }
        Rectangle {
            anchors.horizontalCenter: parent.horizontalCenter
            y: (root.videoManager.fullScreen ? 8 : root.topInset + 8)
            width: summary.implicitWidth + 24
            height: summary.implicitHeight + 12
            radius: 6
            color: "#b0081527"
            Text {
                id: summary
                anchors.centerIn: parent
                color: hud.live ? "white" : "#ffac85"
                font.bold: true
                font.pixelSize: Math.max(11, Math.min(hud.width / 42, 17))
                text: !hud.live ? qsTr("LINK LOST") :
                      "GS " + hud.reading(hud.v.groundSpeed, 1) + "   •   " +
                      "HDG " + hud.reading(hud.v.heading, 0) + "   •   " +
                      "ALT " + hud.reading(hud.v.altitudeRelative, 1)
            }
        }
        Item {
            anchors.centerIn: parent
            width: Math.min(270, parent.width * 0.36)
            height: Math.min(parent.height * 0.42, 190)
            clip: true
            readonly property real pitchDeg: hud.live ? hud.v.pitch.rawValue : NaN
            readonly property real rollDeg: hud.live ? hud.v.roll.rawValue : NaN
            visible: Number.isFinite(pitchDeg) && Number.isFinite(rollDeg)
            Item {
                anchors.fill: parent
                rotation: parent.visible ? -parent.rollDeg : 0
                Repeater {
                    model: 17
                    Row {
                        required property int index
                        readonly property int degrees: (index - 8) * 10
                        anchors.horizontalCenter: parent.horizontalCenter
                        y: parent.height / 2 + ((parent.parent.visible ? parent.parent.pitchDeg : 0) - degrees) * 3 - height / 2
                        spacing: 10
                        opacity: degrees === 0 ? 1 : 0.8
                        Rectangle { anchors.verticalCenter: parent.verticalCenter; width: degrees === 0 ? 56 : 20; height: 3; color: "white"; border.color: "#66000000" }
                        Text { text: degrees; color: "white"; style: Text.Outline; styleColor: "#70000000"; font.pixelSize: 12 }
                        Rectangle { anchors.verticalCenter: parent.verticalCenter; width: degrees === 0 ? 56 : 20; height: 3; color: "white"; border.color: "#66000000" }
                    }
                }
            }
            Row {
                anchors.centerIn: parent
                spacing: 7
                Rectangle { width: 23; height: 4; color: "#ffc449"; border.color: "#492900" }
                Rectangle { width: 5; height: 5; radius: 3; color: "#ffc449" }
                Rectangle { width: 23; height: 4; color: "#ffc449"; border.color: "#492900" }
            }
        }
    }

    OnScreenGimbalController {
        id:                      onScreenGimbalController
        anchors.fill:            parent
        cameraTrackingEnabled:   !!(videoStreaming.camera && videoStreaming.camera.trackingEnabled)
    }

    OnScreenCameraTrackingController {
        id:                      cameraTrackingController
        anchors.fill:            parent
        camera:                  videoStreaming.showsVehicleVideo ? videoStreaming.camera : null
        videoWidth:              videoStreaming.videoWidth
        videoHeight:             videoStreaming.videoHeight
        pictureRotation:         root.videoManager.mainSource.pictureRotation
        pictureMirrored:         root.videoManager.mainSource.pictureMirrored
    }

    // Too small to read over the picture-in-picture, whose video they would hide
    Item {
        objectName:     "flyViewVideoObstacles"
        anchors.fill:   parent
        visible:        root.pipState.state !== root.pipState.pipState

        ProximityRadarVideoView{
            anchors.fill:   parent
            vehicle:        QGroundControl.multiVehicleManager.activeVehicle
        }

        ObstacleDistanceOverlayVideo {
            id: obstacleDistance
            showText: root.pipState.state === root.pipState.fullState
        }
    }
}
