package models;

class Ip {
    public var address(default, null):String;
    public var port(default, null):Int;

    public function new(address:String, port:Int) {
        this.address = address;
        this.port = port;
    }
}