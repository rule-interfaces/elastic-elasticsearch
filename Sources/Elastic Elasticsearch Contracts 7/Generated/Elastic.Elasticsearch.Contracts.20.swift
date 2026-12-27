public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension ElasticElasticsearchContracts7.Security.Privilege {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builtin: Builtin.Interface, Sendable {
        public protocol Interface {
            func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin: HTTP.Interface {}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "_security/privilege/_builtin"
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin {
    public enum Reply {}
}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege]
        public var index: [String]
        public var remoteCluster: [ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get.RemoteCluster]

        public init(cluster: [Elastic.Elasticsearch.SecurityClusterPrivilege], index: [String], remoteCluster: [ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get.RemoteCluster]) {
            self.cluster = cluster
            self.index = index
            self.remoteCluster = remoteCluster
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get.RemoteCluster {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monitor_enrich": .monitorEnrich
            case "monitor_stats": .monitorStats
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monitorEnrich: "monitor_enrich"
        case .monitorStats: "monitor_stats"
        case .other(let value): value
        }
    }
}

extension ElasticElasticsearchContracts7.Security.Privilege.Builtin.Reply.Get {
    public enum RemoteCluster: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitorEnrich
        case monitorStats
        case other(String)
    }
}
