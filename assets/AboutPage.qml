import bb.cascades 1.4
Page {
    id: aboutPage
    property variant appRoot: null
    property variant navigator: null
    property Page updateView

    titleBar: TitleBar { title: "关于" }

    actions: [
        ActionItem {
            objectName: "checkUpdateAction"
            title: qsTr("检查更新")
            imageSource: "asset:///icons/ic_sync.png"
            ActionBar.placement: ActionBarPlacement.OnBar
            onTriggered: aboutPage.openUpdate()
        }
    ]

    function openUpdate() {
        if (! navigator)
            return
        if (! updateView) {
            updateView = updateDef.createObject(navigator)
            updateView.navigator = navigator
            updateView.updater = softwareUpdater
        }
        navigator.push(updateView)
    }

    ScrollView {
        scrollViewProperties.scrollMode: ScrollMode.Vertical
        Container {
            leftPadding: ui.du(3)
            rightPadding: ui.du(3)
            topPadding: ui.du(3)
            Label { text: "知乎 for BlackBerry 10"; multiline: true; textStyle.base: SystemDefaults.TextStyles.TitleText }
            Label { text: softwareUpdater.installedVersion + " · Cascades 原生版"; textStyle.base: SystemDefaults.TextStyles.SmallText }
            Label { text: "非官方客户端。知乎内容与商标归各自权利人所有。"; multiline: true }
            Label { text: "参考与许可" }
            Label { text: "接口与请求签名参考 zly2006 的 Zhihu++（AGPL-3.0）；日报接口参考 liuwanlin 的 ZhihuDaily Cascades。"; multiline: true; textStyle.base: SystemDefaults.TextStyles.BodyText }
            
        }
    }

    attachedObjects: [
        ComponentDefinition {
            id: updateDef
            source: "SoftwareUpdatePage.qml"
        }
    ]
}
