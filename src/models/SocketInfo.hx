package models;

import enums.NetId;

class SocketInfo {
    private var netId:NetId;
    private var localIp:String;
    private var localPort:Int;
    private var remoteIp:String;
    private var remotePort:Int;
    private var state:String;
    private var transmitQueue:Int;
    private var receiveQueue:Int;
    private var uId:String;

    public function new(
        netId:NetId,
        localIp:String,
        localPort:Int,
        remoteIp:String,
        remotePort:Int,
        state:String,
        transmitQueue:Int,
        receiveQueue:Int,
        uId:String  
    ) {
        this.netId = netId;
        this.localIp = localIp;
        this.localPort = localPort;
        this.remoteIp = remoteIp;
        this.remotePort = remotePort;
        this.state = state;
        this.transmitQueue = transmitQueue;
        this.receiveQueue = receiveQueue;
        this.uId = uId;
    }
}