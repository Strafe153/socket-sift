package utils;

import models.Ip;

using utils.StringExtensions;

class IpParser {
    public static function ipV4(value:String):Ip {
        var addressParts:Array<Int> = [];
        var segment = 3;

        while (segment >= 0) {
            var chunk = value.substr(segment * 2, 2);
            var parsed = Std.parseInt('0x$chunk');

            addressParts.push(parsed);
            segment--;
        }

        var address = addressParts.join(".");
        var port = value.substr(9, 4).parseHex();

        return new Ip(address, port);
    }

    public static function ipV6(s:String):Ip {
        var addressParts:Array<String> = [];

        for (i in 0...4) {
            var chunk = s.substr(i * 8, 8);

            var byte1 = chunk.substr(0, 2);
            var byte2 = chunk.substr(2, 2);
            var byte3 = chunk.substr(4, 2);
            var byte4 = chunk.substr(6, 2);

            addressParts.push('$byte4$byte3');
            addressParts.push('$byte2$byte1');
        }

        var address = addressParts.join(":");
        var port = s.substr(33, 4).parseHex();

        return new Ip('[$address]', port);
    }
}