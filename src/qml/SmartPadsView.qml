import QtQuick
import QtQuick.Layouts
import QtQuick.Controls
import QtQuick.Dialogs

Item {
    id: root

    property var selectedPad: stateManager ? stateManager.selectedPad : ({})
    // Editor tab. Follows the selected pad's real type; clicking a tab only switches the
    // view (the pad changes type when an option inside the tab is applied), and selecting
    // another pad jumps back to that pad's own tab.
    function categoryFor(p) {
        if (!p) return 0;
        if (p.type === "fx") return 1;
        if (p.type === "mixer") return 2;
        if (p.type === "midi") return 3;
        return 0;
    }
    property int activeCategory: categoryFor(selectedPad)
    property var lastPadKey: undefined
    onSelectedPadChanged: {
        var key = selectedPad ? (String(selectedPad.idx) + ":" + selectedPad.type) : "";
        if (key !== lastPadKey) {
            lastPadKey = key;
            activeCategory = categoryFor(selectedPad);
        }
    }
    property int fxTargetChannel: (root.selectedPad && root.selectedPad.fx_channel !== undefined) ? root.selectedPad.fx_channel : 0
    property int fxTriggerMode: (root.selectedPad && root.selectedPad.fx_mode !== undefined) ? root.selectedPad.fx_mode : 1

    FileDialog {
        id: fileDialog
        title: stateManager ? stateManager.strings.sound_dialog_title : "Seleccionar archivo de sonido para el Pad"
        nameFilters: (stateManager && stateManager.isStreamerX)
            ? (stateManager && stateManager.language === "en" ? ["Streamer X Audio files (*.wav *.mp3)", "All files (*)"] : ["Archivos de audio Streamer X (*.wav *.mp3)", "Todos los archivos (*)"])
            : [stateManager ? stateManager.strings.audio_files_filter : "Archivos de audio (*.wav *.mp3 *.ogg *.flac *.aac)", stateManager ? stateManager.strings.all_files_filter : "Todos los archivos (*)"]
        onAccepted: {
            if (stateManager && selectedFile) {
                stateManager.uploadSoundFile(selectedFile.toString(), "");
            }
        }
    }

    FileDialog {
        id: exportFileDialog
        title: stateManager ? stateManager.strings.export_dialog_title : "Guardar Audio Exportado"
        fileMode: FileDialog.SaveFile
        defaultSuffix: (root.selectedPad && root.selectedPad.file && root.selectedPad.file.endsWith(".mp3")) ? "mp3" : "wav"
        nameFilters: [stateManager ? stateManager.strings.audio_files_filter : "Archivos de audio (*.wav *.mp3)", stateManager ? stateManager.strings.all_files_filter : "Todos los archivos (*)"]
        onAccepted: {
            if (stateManager && selectedFile) {
                stateManager.exportCurrentPad(selectedFile.toString());
            }
        }
    }

    // Horizontal safety net: on very narrow windows the editor keeps a usable width
    // and becomes horizontally scrollable instead of hiding controls under the pad panel.
    Flickable {
        id: hScroll
        anchors.fill: parent
        clip: true
        contentWidth: Math.max(width, 900)
        contentHeight: height
        flickableDirection: Flickable.HorizontalFlick
        boundsBehavior: Flickable.StopAtBounds
        interactive: contentWidth > width
        ScrollBar.horizontal: ScrollBar { policy: hScroll.contentWidth > hScroll.width ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff }

    RowLayout {
        width: hScroll.contentWidth
        height: hScroll.height
        spacing: 0

        // LEFT / CENTER AREA: Pad Configuration and Controls
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0

            // Header Section
            Rectangle {
                Layout.fillWidth: true
                height: 52
                color: "#18181A"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 24
                    anchors.rightMargin: 24

                    Row {
                        spacing: 10
                        Layout.alignment: Qt.AlignVCenter

                        FlatIcon {
                            name: "sound_wave"
                            implicitWidth: 20
                            implicitHeight: 20
                            color: "#CBA158"
                            anchors.verticalCenter: parent.verticalCenter
                        }

                        Text {
                            text: stateManager ? stateManager.strings.customize_smart_pads : "Personalizar SMART Pads"
                            font.pixelSize: 14
                            font.bold: true
                            color: "#FFFFFF"
                            anchors.verticalCenter: parent.verticalCenter
                        }
                    }

                    Item { Layout.fillWidth: true }

                    // Pad Identifier Badge
                    Rectangle {
                        height: 26
                        width: padLabel.implicitWidth + 20
                        radius: 13
                        color: "#28282D"
                        border.color: root.selectedPad && root.selectedPad.color_hex ? root.selectedPad.color_hex : "#CBA158"
                        border.width: 1

                        Text {
                            id: padLabel
                            anchors.centerIn: parent
                            text: (stateManager ? stateManager.strings.pad : "Pad") + " " + (stateManager ? (stateManager.selectedPadIndex + 1) : 1) + " (" + (stateManager ? stateManager.strings.bank : "Banco") + " " + (stateManager ? stateManager.currentBankDisplay : 1) + ")"
                            font.pixelSize: 11
                            font.weight: Font.Medium
                            color: "#FFFFFF"
                        }
                    }
                }

                Rectangle {
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 1
                    color: "#252528"
                }
            }

            // Category Tab Strip (Sound | FX Effects | Mixer | MIDI)
            Rectangle {
                Layout.fillWidth: true
                height: 44
                color: "#151518"

                RowLayout {
                    anchors.fill: parent
                    anchors.leftMargin: 24
                    anchors.rightMargin: 24
                    spacing: 8

                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 6
                        Repeater {
                            model: [
                                {"id": "sound", "name": stateManager ? stateManager.strings.tab_sound : "Sonido", "icon": "tab_sound"},
                                {"id": "fx", "name": stateManager ? stateManager.strings.tab_fx : "Efectos FX", "icon": "tab_fx"},
                                {"id": "mixer", "name": stateManager ? stateManager.strings.tab_mixer : "Mezclador", "icon": "tab_mixer"},
                                {"id": "midi", "name": stateManager ? stateManager.strings.tab_midi : "MIDI", "icon": "tab_midi"}
                            ]

                            Rectangle {
                                // Shrinks on narrow windows so all four tabs stay visible
                                Layout.fillWidth: true
                                Layout.preferredWidth: 114
                                Layout.maximumWidth: 114
                                Layout.minimumWidth: tabRow.implicitWidth + 16
                                height: 32
                                radius: 6
                                color: root.activeCategory === index ? "#CBA158" : (catArea.containsMouse ? "#26262C" : "transparent")
                                border.color: root.activeCategory === index ? "#CBA158" : (catArea.containsMouse ? "#363640" : "transparent")
                                border.width: 1

                                Row {
                                    id: tabRow
                                    anchors.centerIn: parent
                                    spacing: 7
                                    FlatIcon {
                                        anchors.verticalCenter: parent.verticalCenter
                                        name: modelData.icon
                                        implicitWidth: 14
                                        implicitHeight: 14
                                        strokeWidth: 2.0
                                        color: root.activeCategory === index ? "#121214" : (catArea.containsMouse ? "#FFFFFF" : "#B0B0B5")
                                    }
                                    Text {
                                        anchors.verticalCenter: parent.verticalCenter
                                        text: modelData.name
                                        font.pixelSize: 11
                                        font.bold: root.activeCategory === index
                                        color: root.activeCategory === index ? "#121214" : (catArea.containsMouse ? "#FFFFFF" : "#B0B0B5")
                                    }
                                }

                                MouseArea {
                                    id: catArea
                                    anchors.fill: parent
                                    hoverEnabled: true
                                    cursorShape: Qt.PointingHandCursor
                                    onClicked: root.activeCategory = index
                                }
                            }
                        }
                    }

                    Item { Layout.fillWidth: true }
                }

                Rectangle {
                    anchors.bottom: parent.bottom
                    anchors.left: parent.left
                    anchors.right: parent.right
                    height: 1
                    color: "#222226"
                }
            }

            // Main Editor Body (Flickable ScrollView for responsive sizing)
            ScrollView {
                id: editorScroll
                Layout.fillWidth: true
                Layout.fillHeight: true
                clip: true
                contentWidth: availableWidth

                Item {
                    width: editorScroll.availableWidth
                    implicitHeight: editorContent.implicitHeight + 48

                    ColumnLayout {
                        id: editorContent
                        x: 24
                        y: 24
                        width: Math.max(420, editorScroll.availableWidth - 48)
                        spacing: 0

                        // TAB 0: SOUND
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 16
                            visible: root.activeCategory === 0

                            // Audio file actually stored in this pad (the name is just a label)
                            Rectangle {
                                visible: Boolean(root.selectedPad && root.selectedPad.type === "sound" && root.selectedPad.file)
                                Layout.fillWidth: true
                                height: 36
                                radius: 8
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    spacing: 8

                                    Text { text: "💾"; font.pixelSize: 13 }
                                    Text {
                                        Layout.fillWidth: true
                                        elide: Text.ElideMiddle
                                        font.pixelSize: 11
                                        color: "#D0D0D5"
                                        text: (stateManager && stateManager.language === "en" ? "Audio file: " : "Archivo de audio: ")
                                              + (root.selectedPad && root.selectedPad.file ? String(root.selectedPad.file).split("/").pop() : "")
                                    }
                                }
                            }

                            // Three Main Sound Actions Box
                            Rectangle {
                                Layout.fillWidth: true
                                height: 110
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                RowLayout {
                                    anchors.fill: parent
                                    spacing: 0

                                    // 1. Choose File
                                    Item {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true

                                        ColumnLayout {
                                            anchors.centerIn: parent
                                            spacing: 8

                                            FlatIcon {
                                                Layout.alignment: Qt.AlignHCenter
                                                name: "folder"
                                                implicitWidth: 26
                                                implicitHeight: 26
                                                color: actArea1.containsMouse ? "#CBA158" : "#C8C8CC"
                                            }
                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: stateManager ? stateManager.strings.choose_file : "Elegir Archivo"
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: actArea1.containsMouse ? "#FFFFFF" : "#C8C8CC"
                                            }
                                        }

                                        MouseArea {
                                            id: actArea1
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: Qt.PointingHandCursor
                                            onClicked: fileDialog.open()
                                        }
                                    }

                                    Rectangle { width: 1; height: 60; color: "#2E2E33"; Layout.alignment: Qt.AlignVCenter }

                                    // 2. Drag & Drop
                                    Item {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true

                                        ColumnLayout {
                                            anchors.centerIn: parent
                                            spacing: 8

                                            FlatIcon {
                                                Layout.alignment: Qt.AlignHCenter
                                                name: "drag_drop"
                                                implicitWidth: 26
                                                implicitHeight: 26
                                                color: dropArea.containsDrag ? "#CBA158" : "#C8C8CC"
                                            }
                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: stateManager ? stateManager.strings.drag_drop : "Arrastrar y Soltar"
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: dropArea.containsDrag ? "#CBA158" : "#C8C8CC"
                                            }
                                        }

                                        DropArea {
                                            id: dropArea
                                            anchors.fill: parent
                                            onDropped: (drop) => {
                                                if (drop.hasUrls && drop.urls.length > 0) {
                                                    stateManager.uploadSoundFile(drop.urls[0].toString(), "");
                                                }
                                            }
                                        }
                                    }

                                    Rectangle { width: 1; height: 60; color: "#2E2E33"; Layout.alignment: Qt.AlignVCenter }

                                    // 3. Export
                                    Item {
                                        Layout.fillWidth: true
                                        Layout.fillHeight: true

                                        readonly property bool hasAudio: Boolean(root.selectedPad && root.selectedPad.file && root.selectedPad.type !== "empty")

                                        ColumnLayout {
                                            anchors.centerIn: parent
                                            spacing: 8

                                            FlatIcon {
                                                Layout.alignment: Qt.AlignHCenter
                                                name: "export"
                                                implicitWidth: 26
                                                implicitHeight: 26
                                                color: parent.parent.hasAudio ? (actArea3.containsMouse ? "#CBA158" : "#C8C8CC") : "#55555A"
                                            }
                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: stateManager ? stateManager.strings.export_audio : "Exportar Audio"
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: parent.parent.hasAudio ? (actArea3.containsMouse ? "#FFFFFF" : "#C8C8CC") : "#55555A"
                                            }
                                        }

                                        MouseArea {
                                            id: actArea3
                                            anchors.fill: parent
                                            hoverEnabled: true
                                            cursorShape: parent.hasAudio ? Qt.PointingHandCursor : Qt.ArrowCursor
                                            onClicked: {
                                                if (!parent.hasAudio) {
                                                    if (stateManager) stateManager.toastMessage(stateManager.strings.no_audio_export);
                                                    return;
                                                }
                                                let padName = (root.selectedPad && root.selectedPad.name) ? root.selectedPad.name.replace(/[^a-zA-Z0-9_-]/g, "_") : "pad_audio";
                                                let ext = (root.selectedPad && root.selectedPad.file && root.selectedPad.file.endsWith(".mp3")) ? ".mp3" : ".wav";
                                                exportFileDialog.currentFile = "file://" + padName + ext;
                                                exportFileDialog.open();
                                            }
                                        }
                                    }
                                }
                            }

                            // Official RØDE Factory Sounds Picker
                            Rectangle {
                                Layout.fillWidth: true
                                height: factoryCol.height + 28
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                ColumnLayout {
                                    id: factoryCol
                                    anchors.top: parent.top
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.margins: 14
                                    spacing: 10

                                    RowLayout {
                                        spacing: 8
                                        FlatIcon {
                                            name: "speaker"
                                            implicitWidth: 14
                                            implicitHeight: 14
                                            color: "#CBA158"
                                        }
                                        Text {
                                            text: stateManager ? stateManager.strings.factory_sounds : "Sonidos de Fábrica"
                                            font.pixelSize: 12
                                            font.bold: true
                                            color: "#FFFFFF"
                                        }
                                        Item { Layout.fillWidth: true }
                                        Text {
                                            text: stateManager ? stateManager.strings.load_factory_sound : "Cargar sonido oficial RØDE"
                                            font.pixelSize: 10
                                            color: "#8E8E93"
                                        }
                                    }

                                    GridLayout {
                                        Layout.fillWidth: true
                                        columns: 4
                                        rowSpacing: 6
                                        columnSpacing: 6

                                        Repeater {
                                            model: stateManager ? stateManager.factorySounds : []

                                            Rectangle {
                                                Layout.fillWidth: true
                                                height: 30
                                                radius: 6
                                                color: factArea.containsMouse ? "#32323A" : "#242428"
                                                border.color: factArea.containsMouse ? "#CBA158" : "#323238"
                                                border.width: 1

                                                Text {
                                                    anchors.centerIn: parent
                                                    text: modelData.name
                                                    font.pixelSize: 10
                                                    font.weight: Font.Medium
                                                    color: factArea.containsMouse ? "#FFFFFF" : "#D0D0D5"
                                                }

                                                MouseArea {
                                                    id: factArea
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        if (stateManager) stateManager.loadFactorySound(modelData.id);
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            // Playback Options & Gain Card
                            Rectangle {
                                Layout.fillWidth: true
                                implicitHeight: playbackCol.implicitHeight + 28
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                ColumnLayout {
                                    id: playbackCol
                                    anchors.top: parent.top
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.margins: 14
                                    spacing: 14

                                    // Playback options (Toggle, Loop, Replay)
                                    RowLayout {
                                        Layout.alignment: Qt.AlignHCenter
                                        spacing: 40

                                        // Mode (Toggle / One Shot / Hold)
                                        ColumnLayout {
                                            spacing: 6
                                            Layout.alignment: Qt.AlignHCenter

                                            Rectangle {
                                                width: 44
                                                height: 44
                                                radius: 22
                                                color: modeArea.containsMouse ? "#2C2C32" : "#222226"
                                                border.color: modeArea.containsMouse ? "#44444D" : "#323238"
                                                border.width: 1
                                                Layout.alignment: Qt.AlignHCenter

                                                FlatIcon {
                                                    anchors.centerIn: parent
                                                    name: {
                                                        let m = (root.selectedPad && root.selectedPad.mode !== undefined) ? root.selectedPad.mode : "toggle";
                                                        return (m === "oneshot") ? "oneshot" : ((m === "hold") ? "hold" : "toggle");
                                                    }
                                                    implicitWidth: 20
                                                    implicitHeight: 20
                                                    color: "#FFFFFF"
                                                }

                                                MouseArea {
                                                    id: modeArea
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        let current = (root.selectedPad && root.selectedPad.mode !== undefined) ? root.selectedPad.mode : "toggle";
                                                        let next = (current === "toggle") ? "oneshot" : ((current === "oneshot") ? "hold" : "toggle");
                                                        stateManager.updatePadPlayMode(next);
                                                    }
                                                }
                                            }

                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: {
                                                    let m = (root.selectedPad && root.selectedPad.mode !== undefined) ? root.selectedPad.mode : "toggle";
                                                    return (m === "oneshot") ? (stateManager ? stateManager.strings.mode_oneshot : "One Shot") : ((m === "hold") ? (stateManager ? stateManager.strings.mode_hold : "Hold") : (stateManager ? stateManager.strings.mode_toggle : "Toggle"));
                                                }
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: "#FFFFFF"
                                            }
                                        }

                                        // Loop (Loop Off / On)
                                        ColumnLayout {
                                            spacing: 6
                                            Layout.alignment: Qt.AlignHCenter

                                            Rectangle {
                                                width: 44
                                                height: 44
                                                radius: 22
                                                color: root.selectedPad && root.selectedPad.loop ? "#2C271E" : (loopArea.containsMouse ? "#2C2C32" : "#222226")
                                                border.color: root.selectedPad && root.selectedPad.loop ? "#CBA158" : (loopArea.containsMouse ? "#44444D" : "#323238")
                                                border.width: 1
                                                Layout.alignment: Qt.AlignHCenter

                                                FlatIcon {
                                                    anchors.centerIn: parent
                                                    name: root.selectedPad && root.selectedPad.loop ? "loop_on" : "loop_off"
                                                    implicitWidth: 20
                                                    implicitHeight: 20
                                                    color: root.selectedPad && root.selectedPad.loop ? "#CBA158" : "#8E8E93"
                                                }

                                                MouseArea {
                                                    id: loopArea
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        let current = (root.selectedPad && root.selectedPad.loop !== undefined) ? root.selectedPad.loop : false;
                                                        stateManager.updatePadLoop(!current);
                                                    }
                                                }
                                            }

                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: root.selectedPad && root.selectedPad.loop ? (stateManager ? stateManager.strings.loop_on : "Loop On") : (stateManager ? stateManager.strings.loop_off : "Loop Off")
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: root.selectedPad && root.selectedPad.loop ? "#CBA158" : "#8E8E93"
                                            }
                                        }

                                        // Replay
                                        ColumnLayout {
                                            spacing: 6
                                            Layout.alignment: Qt.AlignHCenter

                                            Rectangle {
                                                width: 44
                                                height: 44
                                                radius: 22
                                                color: root.selectedPad && root.selectedPad.replay ? "#2C271E" : (replayArea.containsMouse ? "#2C2C32" : "#222226")
                                                border.color: root.selectedPad && root.selectedPad.replay ? "#CBA158" : (replayArea.containsMouse ? "#44444D" : "#323238")
                                                border.width: 1
                                                Layout.alignment: Qt.AlignHCenter

                                                FlatIcon {
                                                    anchors.centerIn: parent
                                                    name: "replay"
                                                    implicitWidth: 20
                                                    implicitHeight: 20
                                                    color: root.selectedPad && root.selectedPad.replay ? "#CBA158" : "#8E8E93"
                                                }

                                                MouseArea {
                                                    id: replayArea
                                                    anchors.fill: parent
                                                    hoverEnabled: true
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: {
                                                        let current = (root.selectedPad && root.selectedPad.replay !== undefined) ? root.selectedPad.replay : false;
                                                        stateManager.updatePadReplay(!current);
                                                    }
                                                }
                                            }

                                            Text {
                                                Layout.alignment: Qt.AlignHCenter
                                                text: stateManager ? stateManager.strings.replay : "Replay"
                                                font.pixelSize: 11
                                                font.weight: Font.Medium
                                                color: root.selectedPad && root.selectedPad.replay ? "#CBA158" : "#8E8E93"
                                            }
                                        }
                                    }

                                    Rectangle {
                                        Layout.fillWidth: true
                                        height: 1
                                        color: "#26262E"
                                    }

                                    // Gain Level Slider
                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 14

                                        Text {
                                            text: stateManager ? stateManager.strings.gain : "Ganancia:"
                                            font.pixelSize: 12
                                            color: "#8E8E93"
                                        }

                                        Slider {
                                            id: gainSlider
                                            Layout.fillWidth: true
                                            from: -12.0
                                            to: 12.0
                                            stepSize: 0.5
                                            value: (root.selectedPad && root.selectedPad.gain !== undefined) ? root.selectedPad.gain : 0.0

                                            onMoved: {
                                                stateManager.updatePadGain(value);
                                            }
                                        }

                                        Text {
                                            text: (gainSlider.value > 0 ? "+" : "") + gainSlider.value.toFixed(1) + " dB"
                                            font.pixelSize: 12
                                            font.bold: true
                                            color: "#CBA158"
                                            Layout.preferredWidth: 56
                                            horizontalAlignment: Text.AlignRight
                                        }
                                    }
                                }
                            }
                        }

                        // TAB 1: FX EFFECTS
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 14
                            visible: root.activeCategory === 1

                            readonly property var activeFxObj: (root.selectedPad && root.selectedPad.type === "fx" && root.selectedPad.fx) ? root.selectedPad.fx : ({})
                            readonly property int activeFxCount: {
                                var f = activeFxObj;
                                var keys = ["reverbOn", "echoOn", "distortionOn", "pitchShiftOn", "robotOn", "voiceDisguiseOn"];
                                var cnt = 0;
                                for (var i = 0; i < keys.length; i++) {
                                    if (f[keys[i]]) cnt++;
                                }
                                return cnt;
                            }

                            // Top Control Bar (Mode & Microphone)
                            Rectangle {
                                Layout.fillWidth: true
                                height: 50
                                radius: 8
                                color: "#181920"
                                border.color: "#282B35"
                                border.width: 1

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 16
                                    anchors.rightMargin: 16
                                    spacing: 24

                                    // Mode
                                    RowLayout {
                                        spacing: 10
                                        Text {
                                            text: stateManager && stateManager.language === "en" ? "Mode:" : "Modo:"
                                            font.pixelSize: 13
                                            font.bold: true
                                            color: "#FFFFFF"
                                        }
                                        Row {
                                            spacing: 6
                                            Repeater {
                                                model: [
                                                    {"v": 1, "t": stateManager && stateManager.language === "en" ? "Latching" : "Enclavado"},
                                                    {"v": 0, "t": stateManager && stateManager.language === "en" ? "Momentary" : "Momentáneo"}
                                                ]
                                                Rectangle {
                                                    readonly property bool sel: root.fxTriggerMode === modelData.v
                                                    width: fxSegText.implicitWidth + 24
                                                    height: 32
                                                    radius: 6
                                                    color: sel ? "#CBA158" : "#22242D"
                                                    Text {
                                                        id: fxSegText
                                                        anchors.centerIn: parent
                                                        text: modelData.t
                                                        font.pixelSize: 12
                                                        font.bold: parent.sel
                                                        color: parent.sel ? "#121214" : "#D0D4DC"
                                                    }
                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: if (stateManager) stateManager.setPadFxTrigger(modelData.v)
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    // Microphone selector (Duo / Pro II)
                                    RowLayout {
                                        visible: !(stateManager && stateManager.isStreamerX)
                                        spacing: 10
                                        Text {
                                            text: stateManager && stateManager.language === "en" ? "Microphone:" : "Micrófono:"
                                            font.pixelSize: 13
                                            font.bold: true
                                            color: "#FFFFFF"
                                        }
                                        Row {
                                            spacing: 6
                                            Repeater {
                                                model: [{"v": 0, "t": "Mic 1"}, {"v": 1, "t": "Mic 2"}]
                                                Rectangle {
                                                    readonly property bool sel: root.fxTargetChannel === modelData.v
                                                    width: micSegText.implicitWidth + 24
                                                    height: 32
                                                    radius: 6
                                                    color: sel ? "#CBA158" : "#22242D"
                                                    Text {
                                                        id: micSegText
                                                        anchors.centerIn: parent
                                                        text: modelData.t
                                                        font.pixelSize: 12
                                                        font.bold: parent.sel
                                                        color: parent.sel ? "#121214" : "#D0D4DC"
                                                    }
                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: if (stateManager) stateManager.setPadFxInput(modelData.v)
                                                    }
                                                }
                                            }
                                        }
                                    }

                                    Item { Layout.fillWidth: true }
                                }
                            }

                            // Subtitle description (matches official UI)
                            Text {
                                Layout.fillWidth: true
                                Layout.topMargin: 2
                                Layout.bottomMargin: 2
                                wrapMode: Text.WordWrap
                                font.pixelSize: 12
                                color: "#8E929E"
                                text: stateManager && stateManager.language === "en"
                                      ? "Turn on one or several effects: they all apply together while the pad is active."
                                      : "Activa uno o varios efectos: se aplican todos juntos mientras el pad está activo."
                            }

                            // 2-column Stackable Voice Effects Grid matching official hardware layout
                            GridLayout {
                                Layout.fillWidth: true
                                columns: 2
                                rowSpacing: 12
                                columnSpacing: 12

                                Repeater {
                                    model: [
                                        {"on": "reverbOn", "name": "Reverb", "icon": "🏛️", "h": 136,
                                         "params": [
                                            {"p": "reverbMix", "l": "Level", "lEs": "Nivel", "d": 0.5, "f": 0, "t": 1, "k": "pct"},
                                            {"p": "reverbModel", "l": "Size", "lEs": "Tamaño", "d": 0.6, "f": 0, "t": 1, "k": "size"}]},
                                        {"on": "echoOn", "name": "Echo", "icon": "🔊", "h": 136,
                                         "params": [
                                            {"p": "echoMix", "l": "Level", "lEs": "Nivel", "d": 0.5, "f": 0, "t": 1, "k": "pct"},
                                            {"p": "echoDelay", "l": "Delay", "lEs": "Retardo", "d": 0.165, "f": 0, "t": 1, "k": "pct"},
                                            {"p": "echoDecay", "l": "Decay", "lEs": "Caída", "d": 0.5, "f": 0, "t": 1, "k": "pct"}]},
                                        {"on": "distortionOn", "name": "Megaphone", "icon": "📢", "h": 86,
                                         "params": [
                                            {"p": "distortionIntensity", "l": "Intensity", "lEs": "Intensidad", "d": 0.7, "f": 0, "t": 1, "k": "pct"}]},
                                        {"on": "robotOn", "name": "Robot", "icon": "🤖", "h": 86,
                                         "params": []},
                                        {"on": "voiceDisguiseOn", "name": "Voice Disguise", "icon": "🎭", "h": 86,
                                         "params": []},
                                        {"on": "pitchShiftOn", "name": "Pitch Shift", "icon": "🎼", "h": 86,
                                         "params": [
                                            {"p": "pitchShiftSemitones", "l": "Semitones", "lEs": "Semitonos", "d": 7, "f": -12, "t": 12, "k": "st"}]}
                                    ]

                                    Rectangle {
                                        id: fxCard
                                        readonly property var fx: (root.selectedPad && root.selectedPad.type === "fx" && root.selectedPad.fx) ? root.selectedPad.fx : ({})
                                        readonly property bool active: Boolean(fx[modelData.on])
                                        readonly property var cardData: modelData
                                        Layout.fillWidth: true
                                        Layout.preferredHeight: modelData.h
                                        radius: 10
                                        color: "#181A20"
                                        border.color: active ? "#CBA158" : "#282B35"
                                        border.width: active ? 2 : 1

                                        ColumnLayout {
                                            id: fxCardCol
                                            anchors.fill: parent
                                            anchors.margins: 12
                                            spacing: 6

                                            // Header: Emoji + Title + Switch
                                            RowLayout {
                                                Layout.fillWidth: true
                                                spacing: 8

                                                Text {
                                                    text: fxCard.cardData.icon
                                                    font.pixelSize: 16
                                                }

                                                Text {
                                                    Layout.fillWidth: true
                                                    text: fxCard.cardData.name
                                                    font.pixelSize: 14
                                                    font.bold: true
                                                    color: "#FFFFFF"
                                                    elide: Text.ElideRight
                                                }

                                                // Clean Toggle Switch matching reference
                                                Rectangle {
                                                    width: 36
                                                    height: 20
                                                    radius: 10
                                                    color: fxCard.active ? "#284D4F" : "#353842"

                                                    Rectangle {
                                                        width: 14
                                                        height: 14
                                                        radius: 7
                                                        anchors.verticalCenter: parent.verticalCenter
                                                        x: fxCard.active ? parent.width - width - 3 : 3
                                                        color: fxCard.active ? "#4B7E7E" : "#555864"

                                                        Behavior on x {
                                                            NumberAnimation { duration: 120 }
                                                        }
                                                    }

                                                    MouseArea {
                                                        anchors.fill: parent
                                                        cursorShape: Qt.PointingHandCursor
                                                        onClicked: if (stateManager) stateManager.setPadFxParam(fxCard.cardData.on, !fxCard.active)
                                                    }
                                                }
                                            }

                                            Item {
                                                visible: fxCard.cardData.params.length === 0
                                                Layout.fillHeight: true
                                            }

                                            // Sliders
                                            Repeater {
                                                model: fxCard.cardData.params
                                                RowLayout {
                                                    Layout.fillWidth: true
                                                    spacing: 8
                                                    opacity: fxCard.active ? 1.0 : 0.45

                                                    Text {
                                                        text: stateManager && stateManager.language === "en" ? modelData.l : modelData.lEs
                                                        font.pixelSize: 11
                                                        color: "#8E929E"
                                                        Layout.preferredWidth: 60
                                                    }

                                                    Slider {
                                                        id: fxSlider
                                                        Layout.fillWidth: true
                                                        implicitHeight: 20
                                                        enabled: fxCard.active
                                                        from: modelData.f
                                                        to: modelData.t
                                                        stepSize: modelData.k === "st" ? 0.5 : (modelData.k === "size" ? 0.25 : 0.01)
                                                        snapMode: Slider.SnapAlways
                                                        value: fxCard.fx[modelData.p] !== undefined ? fxCard.fx[modelData.p] : modelData.d
                                                        onMoved: if (stateManager) stateManager.setPadFxParam(modelData.p, value)

                                                        background: Rectangle {
                                                            x: fxSlider.leftPadding
                                                            y: fxSlider.topPadding + fxSlider.availableHeight / 2 - height / 2
                                                            implicitWidth: 120
                                                            implicitHeight: 4
                                                            width: fxSlider.availableWidth
                                                            height: implicitHeight
                                                            radius: 2
                                                            color: "#22242D"

                                                            Rectangle {
                                                                width: fxSlider.visualPosition * parent.width
                                                                height: parent.height
                                                                color: "#356D70"
                                                                radius: 2
                                                            }
                                                        }

                                                        handle: Rectangle {
                                                            x: fxSlider.leftPadding + fxSlider.visualPosition * (fxSlider.availableWidth - width)
                                                            y: fxSlider.topPadding + fxSlider.availableHeight / 2 - height / 2
                                                            implicitWidth: 14
                                                            implicitHeight: 14
                                                            radius: 7
                                                            color: "#4E5664"
                                                            border.color: "#3A404C"
                                                            border.width: 1
                                                        }
                                                    }

                                                    Text {
                                                        font.pixelSize: 11
                                                        font.bold: true
                                                        color: fxCard.active ? (modelData.k === "st" ? "#CBA158" : "#B8BDC8") : "#606470"
                                                        Layout.preferredWidth: 44
                                                        horizontalAlignment: Text.AlignRight
                                                        text: modelData.k === "st" ? ((fxSlider.value > 0 ? "+" : "") + fxSlider.value.toFixed(1))
                                                              : modelData.k === "size" ? ["S", "M", "L", "XL", "XXL"][Math.round(fxSlider.value * 4)]
                                                              : Math.round(fxSlider.value * 100) + "%"
                                                    }
                                                }
                                            }

                                            Item {
                                                visible: fxCard.cardData.params.length > 0
                                                Layout.fillHeight: true
                                            }
                                        }
                                    }
                                }
                            }
                        }

                        // TAB 2: MIXER
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 14
                            visible: root.activeCategory === 2

                            // Mixer pad trigger bar (matches FX tab top bar)
                            Rectangle {
                                visible: Boolean(root.selectedPad && root.selectedPad.type === "mixer")
                                Layout.fillWidth: true
                                height: 52
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                RowLayout {
                                    anchors.fill: parent
                                    anchors.leftMargin: 12
                                    anchors.rightMargin: 12
                                    spacing: 10

                                    Text {
                                        text: stateManager && stateManager.language === "en" ? "Mode:" : "Modo:"
                                        font.pixelSize: 12; font.bold: true; color: "#FFFFFF"
                                    }

                                    Row {
                                        spacing: 4
                                        Repeater {
                                            model: [{"v": 1, "t": stateManager && stateManager.language === "en" ? "Latching" : "Enclavado"},
                                                    {"v": 0, "t": stateManager && stateManager.language === "en" ? "Momentary" : "Momentáneo"}]
                                            Rectangle {
                                                readonly property bool sel: Boolean(root.selectedPad) && (root.selectedPad.mixer_trigger === undefined ? 0 : root.selectedPad.mixer_trigger) === modelData.v
                                                width: mtText.implicitWidth + 20
                                                height: 28
                                                radius: 6
                                                color: sel ? "#CBA158" : "#26262C"
                                                Text {
                                                    id: mtText
                                                    anchors.centerIn: parent
                                                    text: modelData.t
                                                    font.pixelSize: 11
                                                    font.bold: parent.sel
                                                    color: parent.sel ? "#121214" : "#D0D0D0"
                                                }
                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: if (stateManager) stateManager.setPadMixerTrigger(modelData.v)
                                                }
                                            }
                                        }
                                    }

                                    Item { Layout.fillWidth: true }

                                    Rectangle {
                                        height: 24
                                        width: mixActiveBadge.implicitWidth + 18
                                        radius: 12
                                        color: "#2D2820"
                                        border.color: "#CBA158"
                                        border.width: 1

                                        Text {
                                            id: mixActiveBadge
                                            anchors.centerIn: parent
                                            font.pixelSize: 10
                                            font.bold: true
                                            color: "#CBA158"
                                            text: (root.selectedPad && root.selectedPad.name) ? root.selectedPad.name : "Mixer"
                                        }
                                    }
                                }
                            }

                            Repeater {
                                // mode = PAD.padMixerMode. Back Channel (3) is not offered: on the Streamer X it
                                // fired the Censor tone and reset the unit, and it is untested on Duo / Pro II.
                                // Streamer X (RØDE Unify): Censor, Fade In/Out and Ducking only
                                model: [
                                    {"mode": 0, "name": "Censor", "desc": (stateManager && stateManager.language === "en" ? "While pressed, a sound plays and all channels are muted" : "Mientras lo pulsas suena un pitido y se silencian todos los canales"), "icon": "🔇"},
                                    {"mode": 1, "name": "Trash Talk", "desc": (stateManager && stateManager.language === "en" ? "Mutes the audio sent to remote guests, so they can't hear you" : "Silencia el audio que se envía a los invitados remotos para que no te escuchen"), "icon": "🗣️"},
                                    {"mode": 2, "name": "Fade In/Out", "desc": (stateManager && stateManager.language === "en" ? "Fades all channels out; pressing again fades them back in" : "Funde todos los canales a silencio; al pulsarlo otra vez vuelven a entrar"), "icon": "🌗"},
                                    {"mode": 4, "name": "Ducking", "desc": (stateManager && stateManager.language === "en" ? "While active, other channels drop whenever the microphone picks up sound" : "Mientras está activo, baja los demás canales cada vez que el micrófono capta sonido"), "icon": "📉"}
                                ].filter(function(m) { return !(stateManager && stateManager.isStreamerX && m.mode === 1); })

                                Rectangle {
                                    readonly property bool isCurrent: Boolean(root.selectedPad && root.selectedPad.type === "mixer"
                                                                              && root.selectedPad.mixer_mode === modelData.mode)
                                    Layout.fillWidth: true
                                    height: 76
                                    radius: 10
                                    color: isCurrent ? "#2E281C" : (mixCardArea.containsMouse ? "#25252B" : "#1C1C20")
                                    border.color: isCurrent ? "#CBA158" : (mixCardArea.containsMouse ? "#5A5040" : "#2C2C34")
                                    border.width: isCurrent ? 2 : 1

                                    RowLayout {
                                        anchors.fill: parent
                                        anchors.margins: 14
                                        spacing: 14

                                        Text { text: modelData.icon; font.pixelSize: 26 }
                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 4
                                            Text { text: modelData.name; font.pixelSize: 14; font.bold: true; color: parent.parent.parent.isCurrent ? "#CBA158" : "#FFFFFF" }
                                            Text { text: modelData.desc; font.pixelSize: 11; color: "#9A9A9E"; wrapMode: Text.WordWrap; Layout.fillWidth: true }
                                        }
                                        Text {
                                            visible: parent.parent.isCurrent
                                            text: "✓"
                                            font.pixelSize: 16; font.bold: true; color: "#CBA158"
                                        }
                                    }

                                    MouseArea {
                                        id: mixCardArea
                                        anchors.fill: parent
                                        hoverEnabled: true
                                        cursorShape: Qt.PointingHandCursor
                                        onClicked: {
                                            if (stateManager) stateManager.assignPadMixer(modelData.mode);
                                        }
                                    }
                                }
                            }
                            // Back Channel pad (Duo / Pro II): which channels join the private mix with Mic 1
                            Rectangle {
                                visible: Boolean(root.selectedPad && root.selectedPad.type === "mixer" && root.selectedPad.mixer_mode === 3
                                                 && stateManager && !stateManager.isStreamerX)
                                Layout.fillWidth: true
                                height: bcCol.height + 28
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1
                                ColumnLayout {
                                    id: bcCol
                                    anchors.top: parent.top
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.margins: 14
                                    spacing: 8
                                    Text {
                                        text: stateManager && stateManager.language === "en" ? "Back Channel participants (Microphone 1 is always included)" : "Participantes del Back Channel (el Micrófono 1 siempre está incluido)"
                                        font.pixelSize: 13; font.bold: true; color: "#FFFFFF"
                                        wrapMode: Text.WordWrap; Layout.fillWidth: true
                                    }
                                    Flow {
                                        Layout.fillWidth: true
                                        spacing: 8
                                        Repeater {
                                            model: (stateManager && stateManager.isDuo)
                                                ? [{"key": "Mic2", "label": "Mic 2"}, {"key": "Usb1Comms", "label": "USB 1 Chat"}, {"key": "Usb2Main", "label": "USB 2 Main"}, {"key": "Bluetooth", "label": "Bluetooth"}]
                                                : [{"key": "Mic2", "label": "Mic 2"}, {"key": "Mic3", "label": "Mic 3"}, {"key": "Mic4", "label": "Mic 4"}, {"key": "Usb1Comms", "label": "USB 1 Chat"}, {"key": "Usb2Main", "label": "USB 2 Main"}, {"key": "Bluetooth", "label": "Bluetooth"}]
                                            Rectangle {
                                                readonly property bool on: Boolean(root.selectedPad && root.selectedPad.back_channel && root.selectedPad.back_channel[modelData.key])
                                                width: bcLabel.implicitWidth + 28
                                                height: 30
                                                radius: 6
                                                color: on ? "#CBA158" : "#28282E"
                                                Text {
                                                    id: bcLabel
                                                    anchors.centerIn: parent
                                                    text: modelData.label
                                                    font.pixelSize: 11
                                                    font.bold: parent.on
                                                    color: parent.on ? "#121214" : "#D0D0D0"
                                                }
                                                MouseArea {
                                                    anchors.fill: parent
                                                    cursorShape: Qt.PointingHandCursor
                                                    onClicked: if (stateManager) stateManager.setPadBackChannel(modelData.key, !parent.on)
                                                }
                                            }
                                        }
                                    }
                                }
                            }

                            // Fade In/Out pad option: exclude the host microphone from the fade
                            Rectangle {
                                visible: Boolean(root.selectedPad && root.selectedPad.type === "mixer" && root.selectedPad.mixer_mode === 2)
                                Layout.fillWidth: true
                                height: 60
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1
                                RowLayout {
                                    anchors.fill: parent
                                    anchors.margins: 14
                                    spacing: 12
                                    Text { text: "🎙️"; font.pixelSize: 20 }
                                    ColumnLayout {
                                        Layout.fillWidth: true
                                        spacing: 2
                                        Text {
                                            text: stateManager && stateManager.language === "en" ? "Exclude microphone from the fade" : "Excluir el micrófono del fundido"
                                            font.pixelSize: 13; font.bold: true; color: "#FFFFFF"
                                        }
                                        Text {
                                            text: stateManager && stateManager.language === "en" ? "Your voice stays live while everything else fades out" : "Tu voz sigue sonando mientras todo lo demás se funde a silencio"
                                            font.pixelSize: 11; color: "#9A9A9E"
                                        }
                                    }
                                    Switch {
                                        checked: Boolean(root.selectedPad && root.selectedPad.fade_exclude_host)
                                        onToggled: if (stateManager) stateManager.setPadFadeExcludeHost(checked)
                                    }
                                }
                            }

                            // Ducking depth (DUCKER.duckerDepth): global setting, only relevant to Ducking pads
                            Rectangle {
                                visible: Boolean(root.selectedPad && root.selectedPad.type === "mixer" && root.selectedPad.mixer_mode === 4)
                                Layout.fillWidth: true
                                height: duckCol.height + 28
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                ColumnLayout {
                                    id: duckCol
                                    anchors.top: parent.top
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.margins: 14
                                    spacing: 10

                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 12
                                        Text { text: "🎚️"; font.pixelSize: 22 }
                                        ColumnLayout {
                                            Layout.fillWidth: true
                                            spacing: 2
                                            Text {
                                                text: stateManager && stateManager.language === "en" ? "Ducking depth" : "Profundidad del Ducking"
                                                font.pixelSize: 14; font.bold: true; color: "#FFFFFF"
                                            }
                                            Text {
                                                text: stateManager && stateManager.language === "en"
                                                      ? "How much the other channels drop when a Ducking pad is active and the microphone picks up sound. Off = no attenuation."
                                                      : "Cuánto bajan los demás canales cuando un pad de Ducking está activo y el micrófono capta sonido. Desactivado = sin atenuación."
                                                font.pixelSize: 11; color: "#9A9A9E"; wrapMode: Text.WordWrap; Layout.fillWidth: true
                                            }
                                        }
                                        Switch {
                                            checked: stateManager ? stateManager.duckingEnabled : false
                                            onToggled: if (stateManager) stateManager.setDuckingEnabled(checked)
                                        }
                                    }

                                    RowLayout {
                                        Layout.fillWidth: true
                                        spacing: 12
                                        enabled: Boolean(stateManager && stateManager.duckingEnabled)
                                        opacity: enabled ? 1.0 : 0.4
                                        Slider {
                                            id: duckSlider
                                            Layout.fillWidth: true
                                            from: -40; to: -1; stepSize: 1
                                            value: stateManager ? stateManager.duckingDepth : -9
                                            onMoved: if (stateManager) stateManager.setDuckingDepth(value)
                                        }
                                        Text {
                                            text: Math.round(duckSlider.value) + " dB"
                                            font.pixelSize: 12; font.bold: true; color: "#CBA158"
                                            Layout.preferredWidth: 50
                                        }
                                    }
                                }
                            }
                        }

                        // TAB 3: MIDI
                        ColumnLayout {
                            Layout.fillWidth: true
                            spacing: 16
                            visible: root.activeCategory === 3

                            Rectangle {
                                Layout.fillWidth: true
                                height: midiCol.height + 28
                                radius: 10
                                color: "#1C1C20"
                                border.color: "#2C2C34"
                                border.width: 1

                                ColumnLayout {
                                    id: midiCol
                                    anchors.top: parent.top
                                    anchors.left: parent.left
                                    anchors.right: parent.right
                                    anchors.margins: 14
                                    spacing: 14

                                    Text { text: (stateManager && stateManager.language === "en" ? "USB MIDI Command" : "Comando MIDI USB"); font.pixelSize: 14; font.bold: true; color: "#FFFFFF" }

                                    RowLayout {
                                        Text { text: (stateManager && stateManager.language === "en" ? "Message Type:" : "Tipo de Mensaje:"); font.pixelSize: 12; color: "#8E8E93"; Layout.preferredWidth: 140 }
                                        Row {
                                            spacing: 8
                                            Rectangle { width: 90; height: 30; radius: 6; color: "#CBA158"; Text { anchors.centerIn: parent; text: "Control (CC)"; font.pixelSize: 11; font.bold: true; color: "#121214" } }
                                            Rectangle { width: 90; height: 30; radius: 6; color: "#28282E"; Text { anchors.centerIn: parent; text: (stateManager && stateManager.language === "en" ? "Note" : "Nota (Note)"); font.pixelSize: 11; color: "#D0D0D0" } }
                                        }
                                    }

                                    RowLayout {
                                        Text { text: (stateManager && stateManager.language === "en" ? "MIDI Channel (1-16):" : "Canal MIDI (1-16):"); font.pixelSize: 12; color: "#8E8E93"; Layout.preferredWidth: 140 }
                                        Text { text: (stateManager && stateManager.language === "en" ? "Channel 1" : "Canal 1"); font.pixelSize: 12; font.bold: true; color: "#FFFFFF" }
                                    }

                                    RowLayout {
                                        Text { text: (stateManager && stateManager.language === "en" ? "Control / Note:" : "Control / Nota:"); font.pixelSize: 12; color: "#8E8E93"; Layout.preferredWidth: 140 }
                                        Text { text: "#" + (stateManager ? (stateManager.selectedPadIndex + 1) : 1); font.pixelSize: 12; font.bold: true; color: "#CBA158" }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        // RIGHT PANEL: Pad Matrix & Quick Adjustments
        Rectangle {
            Layout.preferredWidth: 320
            Layout.fillHeight: true
            color: "#18181A"

            Rectangle {
                anchors.left: parent.left
                anchors.top: parent.top
                anchors.bottom: parent.bottom
                width: 1
                color: "#252528"
            }

            // Scrollable so the bank selector and trigger button stay reachable on short windows
            ScrollView {
                id: padPanelScroll
                anchors.fill: parent
                clip: true
                contentWidth: availableWidth
                contentHeight: padPanelCol.implicitHeight + 40
                ScrollBar.horizontal.policy: ScrollBar.AlwaysOff
                ScrollBar.vertical.policy: padPanelScroll.contentHeight > padPanelScroll.availableHeight ? ScrollBar.AlwaysOn : ScrollBar.AlwaysOff

                ColumnLayout {
                    id: padPanelCol
                    x: 20
                    y: 20
                    width: padPanelScroll.availableWidth - 40
                    height: Math.max(implicitHeight, padPanelScroll.availableHeight - 40)
                    spacing: 16

                    // Pad Name Header & Edit Icon
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 8

                        TextField {
                            id: nameField
                            // Pad being edited, captured when the field gets focus
                            property int editingPadIndex: -1
                            Layout.fillWidth: true
                            text: (root.selectedPad && root.selectedPad.name !== undefined) ? root.selectedPad.name : ""
                            font.pixelSize: 16
                            font.bold: true
                            color: "#FFFFFF"
                            placeholderText: stateManager ? stateManager.strings.pad_placeholder : "Nombre del Pad..."

                            background: Rectangle {
                                color: nameField.activeFocus ? "#28282D" : "transparent"
                                radius: 4
                                border.color: nameField.activeFocus ? "#CBA158" : "transparent"
                            }

                            onActiveFocusChanged: {
                                if (activeFocus && stateManager) {
                                    editingPadIndex = stateManager.selectedPadIndex;
                                    typedText = "";
                                    dirty = false;
                                }
                            }

                            // Only text typed by the user is ever written to the console
                            property string typedText: ""
                            property bool dirty: false
                            onTextEdited: { typedText = text; dirty = true; }

                            onEditingFinished: {
                                if (stateManager && dirty && editingPadIndex >= 0)
                                    stateManager.renamePad(editingPadIndex, typedText);
                                dirty = false;
                                editingPadIndex = -1;
                            }

                            Connections {
                                target: stateManager
                                function onSelectedPadChanged() {
                                    // Another pad was picked: commit the edit to the pad it belongs to
                                    if (nameField.activeFocus && stateManager
                                            && nameField.editingPadIndex >= 0
                                            && nameField.editingPadIndex !== stateManager.selectedPadIndex) {
                                        var idx = nameField.editingPadIndex;
                                        var txt = nameField.typedText;
                                        var wasDirty = nameField.dirty;
                                        nameField.dirty = false;
                                        nameField.editingPadIndex = -1;
                                        nameField.focus = false;
                                        if (wasDirty)
                                            stateManager.renamePad(idx, txt);
                                    }
                                }
                            }
                        }

                        FlatIcon {
                            name: "pencil"
                            implicitWidth: 16
                            implicitHeight: 16
                            color: "#8E8E93"
                        }
                    }

                    // Color Slider & Eraser
                    RowLayout {
                        Layout.fillWidth: true
                        spacing: 12

                        ColorSlider {
                            Layout.fillWidth: true
                            selectedIndex: (root.selectedPad && root.selectedPad.color_idx !== undefined) ? root.selectedPad.color_idx : 0
                            onColorSelected: (idx) => {
                                stateManager.updatePadColor(idx);
                            }
                        }

                        // Clear pad icon
                        Rectangle {
                            width: 30
                            height: 30
                            radius: 6
                            color: clearArea.containsMouse ? "#3A2A2A" : "transparent"

                            FlatIcon {
                                anchors.centerIn: parent
                                name: "eraser"
                                implicitWidth: 18
                                implicitHeight: 18
                                color: clearArea.containsMouse ? "#FF6666" : "#8E8E93"
                            }

                            MouseArea {
                                id: clearArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: stateManager.clearCurrentPad()
                            }
                        }
                    }

                    Item { height: 6 }

                    // The Pad Matrix (Duo 2x3, Pro II 2x4, Streamer X 2x2)
                    PadGrid {
                        Layout.alignment: Qt.AlignHCenter
                    }

                    // Bank Navigation (< Banco 4 de 8 >) grouped directly below pads
                    RowLayout {
                        Layout.alignment: Qt.AlignHCenter
                        spacing: 16

                        Rectangle {
                            width: 28
                            height: 28
                            radius: 14
                            color: prevArea.containsMouse ? "#2E2E34" : "#202024"
                            border.color: "#303038"
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "‹"
                                font.pixelSize: 22
                                font.bold: true
                                color: prevArea.containsMouse ? "#FFFFFF" : "#8E8E93"
                            }

                            MouseArea {
                                id: prevArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: stateManager.prevBank()
                            }
                        }

                        Text {
                            text: (stateManager ? stateManager.strings.bank : "Banco") + " " + (stateManager ? stateManager.currentBankDisplay : 1) + " " + (stateManager ? stateManager.strings.of : "de") + " 8"
                            font.pixelSize: 12
                            font.bold: true
                            color: "#E0E0E0"
                        }

                        Rectangle {
                            width: 28
                            height: 28
                            radius: 14
                            color: nextArea.containsMouse ? "#2E2E34" : "#202024"
                            border.color: "#303038"
                            border.width: 1

                            Text {
                                anchors.centerIn: parent
                                text: "›"
                                font.pixelSize: 22
                                font.bold: true
                                color: nextArea.containsMouse ? "#FFFFFF" : "#8E8E93"
                            }

                            MouseArea {
                                id: nextArea
                                anchors.fill: parent
                                hoverEnabled: true
                                cursorShape: Qt.PointingHandCursor
                                onClicked: stateManager.nextBank()
                            }
                        }
                    }

                    Item { height: 4 }

                    // Test / Trigger Button
                    Button {
                        Layout.alignment: Qt.AlignHCenter
                        text: stateManager ? stateManager.strings.trigger_selected : "▶ Disparar Pad Seleccionado"
                        HoverHandler { cursorShape: Qt.PointingHandCursor }

                        contentItem: Text {
                            text: parent.text
                            font.pixelSize: 12
                            font.weight: Font.Medium
                            color: "#FFFFFF"
                            horizontalAlignment: Text.AlignHCenter
                            verticalAlignment: Text.AlignVCenter
                        }

                        background: Rectangle {
                            implicitWidth: 230
                            implicitHeight: 34
                            radius: 6
                            color: parent.down ? "#1E6B38" : (parent.hovered ? "#2D8A4E" : "#24733F")
                        }

                        onClicked: {
                            if (stateManager) stateManager.triggerPad(stateManager.selectedPadIndex);
                        }
                    }

                    Item { Layout.fillHeight: true }
                }
            }
        }
    }
    }
}
