public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityRemoteClusterPrivileges: Hashable, Sendable, JSON.Coded {
        public var clusters: Elastic.Elasticsearch.Names
        public var privileges: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges.Privileges]

        public init(clusters: Elastic.Elasticsearch.Names, privileges: [Elastic.Elasticsearch.SecurityRemoteClusterPrivileges.Privileges]) {
            self.clusters = clusters
            self.privileges = privileges
        }
    }
}

extension Elastic.Elasticsearch.SecurityRemoteClusterPrivileges.Privileges {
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

extension Elastic.Elasticsearch.SecurityRemoteClusterPrivileges {
    public enum Privileges: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monitorEnrich
        case monitorStats
        case other(String)
    }
}
