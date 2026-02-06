import models.SocketInfo;
import utils.SocketReader;
import haxe.ui.containers.HBox;
import haxe.ui.data.ArrayDataSource;
import haxe.ui.events.UIEvent;

@:build(haxe.ui.ComponentBuilder.build("assets/main-view.xml"))
class MainView extends HBox {
    private final sockets = new ArrayDataSource<SocketInfo>();

    public function new() {
        super();
    }

    override function onReady() {
        super.onReady();
        this.getSockets();
    }

    @:bind(tcp, UIEvent.CHANGE)
    @:bind(udp, UIEvent.CHANGE)
    @:bind(ipv4, UIEvent.CHANGE)
    @:bind(ipv6, UIEvent.CHANGE)
    @:bind(listening, UIEvent.CHANGE)
    private function onCheck(e:UIEvent) {
        this.getSockets();
    }

    private function getSockets() {
        this.sockets.clear();

        var checks:Array<SocketsHandler> = [
            { condition: tcp.selected && ipv4.selected, provider: SocketReader.getTcpIpV4 },
            { condition: tcp.selected && ipv6.selected, provider: SocketReader.getTcpIpV6 },
            { condition: udp.selected && ipv4.selected, provider: SocketReader.getUdpIpV4 },
            { condition: udp.selected && ipv6.selected, provider: SocketReader.getUdpIpV6 }
        ];

        for (check in checks) {
            if (check.condition) {
                var sockets = check.provider(listening.selected);

                for (socket in sockets) {
                    this.sockets.add(socket);
                }
            }
        }

        this.socketsTable.dataSource = sockets;
    }
}

typedef SocketsHandler = {
    var condition:Bool;
    var provider:(Bool) -> Array<SocketInfo>;
}