package utils;

import enums.NetId;
import enums.TcpState;
import enums.UdpState;
import models.Ip;
import models.SocketInfo;

using utils.StringExtensions;

class SocketReader {
    private static final tcpStateMap:Map<String, String> = [
        "01" => TcpState.Estab,
        "02" => TcpState.SynSent,
        "03" => TcpState.SynReceived,
        "04" => TcpState.FinWait1,
        "05" => TcpState.FinWait2,
        "06" => TcpState.TimeWait,
        "07" => TcpState.Close,
        "08" => TcpState.CloseWait,
        "09" => TcpState.LastLack,
        "0A" => TcpState.Listen,
        "0B" => TcpState.Closing
    ];

    private static final udpStateMap:Map<String, String> = [
        "01" => UdpState.Estab,
        "07" => UdpState.Unconn
    ];

    public static function getTcpIpV4(listeningOnly:Bool):Array<SocketInfo> {
        return getSockets("tcp", NetId.Tcp, listeningOnly, IpParser.ipV4);
    }

    public static function getTcpIpV6(listeningOnly:Bool):Array<SocketInfo> {
        return getSockets("tcp6", NetId.Tcp, listeningOnly, IpParser.ipV6);
    }

    public static function getUdpIpV4(listeningOnly:Bool):Array<SocketInfo> {
        return getSockets("udp", NetId.Udp, listeningOnly, IpParser.ipV4);
    }
    
    public static function getUdpIpV6(listeningOnly:Bool):Array<SocketInfo> {
        return getSockets("udp6", NetId.Udp, listeningOnly, IpParser.ipV6);
    }

    private static function getSockets(
        file:String,
        netId:NetId,
        listeningOnly:Bool,
        ipFunc:(String) -> Ip
    ):Array<SocketInfo> {
        var file = ProcReader.readFile(file);
        var lines = file.split("\n");

        var sockets:Array<SocketInfo> = [];

        for (i in 1...lines.length - 1) {
            var socket = parseSocket(lines[i], netId, listeningOnly, ipFunc);

            if (socket == null) {
                continue;
            }

            sockets.push(socket);
        }

        return sockets;
    }

    private static function parseSocket(
        line:String,
        netId:NetId,
        listeningOnly:Bool,
        ipFunc:(String) -> Ip
    ):SocketInfo {
        var segments = split(line);
        var hexState = segments[3];

        var state = netId == NetId.Tcp
            ? getTcpState(hexState)
            : getUdpState(hexState);

        var isListening = switch(netId) {
            case NetId.Tcp:
                state == TcpState.Listen;
            case NetId.Udp:
                state == UdpState.Unconn;
            default:
                false;
        };

        if (listeningOnly && !isListening) {
            return null;
        }

        var local = ipFunc(segments[1]);
        var remote = ipFunc(segments[2]);
        var queues = parseQueues(segments[4]);
        var uId = segments[7];

        return new SocketInfo(
            netId,
            local.address,
            local.port,
            remote.address,
            remote.port,
            state,
            queues.transmit,
            queues.receive,
            uId
        );
    }

    private static function split(line:String):Array<String> {
        return StringTools
            .trim(line)
            .split(" ")
            .filter(s -> s != "");
    }

    private static function parseQueues(value:String):QueueInfo {
        var queues = value.split(":");

        return {
            transmit: queues[0].parseHex(),
            receive: queues[1].parseHex()
        };
    }
    
    private static function getTcpState(state:String):String {
        return tcpStateMap.get(state);
    }

    private static function getUdpState(state:String):String {
        return udpStateMap.get(state);
    }
}

typedef QueueInfo = {
    var transmit:Int;
    var receive:Int;
}