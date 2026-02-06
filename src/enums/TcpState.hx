package enums;

enum abstract TcpState(String) to String {
    var Estab = "ESTAB";
    var SynSent = "SYN_SENT";
    var SynReceived = "SYN_RECV";
    var FinWait1 = "FIN_WAIT1";
    var FinWait2 = "FIN_WAIT2";
    var TimeWait = "TIME_WAIT";
    var Close = "CLOSE";
    var CloseWait = "CLOSE_WAIT";
    var LastLack = "LAST_ACK";
    var Listen = "LISTEN";
    var Closing = "CLOSING";
}