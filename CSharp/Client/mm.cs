// mm | Версия неизвестна
// Shipyard-UI-v1 {"w":400,"h":200,"controls":[{"id":1,"kind":"label","x":24,"y":22,"w":352,"h":48,"title":"mm","visible":true,"action":"none","target":0,"value":""},{"id":2,"kind":"button","x":56,"y":114,"w":288,"h":48,"title":"\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c / \u0441\u043a\u0440\u044b\u0442\u044c","visible":true,"action":"toggle","target":1,"value":""}]}
using Barotrauma;
using Microsoft.Xna.Framework;
namespace ImmersiveShipyard {
    public sealed class Panel_mm : IAssemblyPlugin {
        private GUIFrame panel;
        public void PreInitPatching() { }
        public void Initialize() { }
        public void OnLoadCompleted() {
            if (GameMain.GameScreen != null) Mount(GameMain.GameScreen.Frame.RectTransform);
        }
        public void Mount(RectTransform parent) {
            Dispose();
            panel = new GUIFrame(new RectTransform(new Point(400, 200), parent, Anchor.Center));
            var ui1 = new GUITextBlock(new RectTransform(new Point(352, 48), panel.RectTransform, Anchor.TopLeft) { AbsoluteOffset = new Point(24, 22) }, text: "mm", textAlignment: Alignment.Center);
            var ui2 = new GUIButton(new RectTransform(new Point(288, 48), panel.RectTransform, Anchor.TopLeft) { AbsoluteOffset = new Point(56, 114) }, text: "\u041f\u043e\u043a\u0430\u0437\u0430\u0442\u044c / \u0441\u043a\u0440\u044b\u0442\u044c");
            ui2.OnClicked = (button, data) => { ui1.Visible = !ui1.Visible; return true; };
        }
        public void Dispose() {
            if (panel != null) panel.RectTransform.Parent = null;
            panel = null;
        }
    }
}
