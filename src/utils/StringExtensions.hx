package utils;

class StringExtensions {
    public static function parseHex(value:String):Int {
        return Std.parseInt('0x$value');
    }
}