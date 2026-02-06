package utils;

import sys.io.File;

class ProcReader {
    public static function readFile(fileName:String):String {
        var file = File.read('/proc/net/$fileName', false);
        
        var bytes = file.readAll();
        var content = bytes.toString();

        file.close();

        return content;
    }
}