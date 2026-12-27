public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch {
    public enum ClusterRemoteInfoClusterRemoteInfo: Hashable, Sendable, JSON.Coded {
        indirect case clusterRemoteInfoClusterRemoteSniffInfo(Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo)
        indirect case clusterRemoteInfoClusterRemoteProxyInfo(Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteInfo {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("proxy") {
                    return .clusterRemoteInfoClusterRemoteProxyInfo(try Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("sniff") {
                    return .clusterRemoteInfoClusterRemoteSniffInfo(try Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .clusterRemoteInfoClusterRemoteSniffInfo(let value): try Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteSniffInfo.coder.json(value)
                case .clusterRemoteInfoClusterRemoteProxyInfo(let value): try Elastic.Elasticsearch.ClusterRemoteInfoClusterRemoteProxyInfo.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
