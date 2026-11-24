import QtQuick 2.0
import QtTest 1.0
import "../qml/widgets"

// TeamLogo must show crests of any pixel size in the same box.
TestCase {
    id: tc
    name: "TeamLogo"

    Component { id: logoC; TeamLogo {} }

    function logo(file, size) {
        var l = logoC.createObject(tc, { size: size, source: Qt.resolvedUrl('images/' + file) });
        tryCompare(l.children[0], 'status', Image.Ready);
        return l;
    }

    function test_every_crest_gets_the_same_box() {
        var files = ['wide.png', 'tall.png', 'small.png'];
        for (var i = 0; i < files.length; i++) {
            var l = logo(files[i], 120);
            compare(l.width, 120);
            compare(l.height, 120);
        }
    }

    function test_big_crests_are_scaled_down_to_fit() {
        var wide = logo('wide.png', 120).children[0];       // 1000 x 400
        compare(wide.paintedWidth, 120);
        compare(wide.paintedHeight, 48);                     // proportions kept
        var tall = logo('tall.png', 120).children[0];       // 300 x 900
        compare(tall.paintedHeight, 120);
        compare(tall.paintedWidth, 40);
    }

    function test_nothing_is_painted_outside_the_box() {
        var files = ['wide.png', 'tall.png', 'small.png'];
        for (var i = 0; i < files.length; i++) {
            var img = logo(files[i], 90).children[0];
            verify(img.paintedWidth <= 90 && img.paintedHeight <= 90, files[i]);
        }
    }

    function test_size_can_change() {
        var l = logo('wide.png', 80);
        l.size = 200;
        compare(l.width, 200);
        compare(l.children[0].paintedWidth, 200);
    }
}
