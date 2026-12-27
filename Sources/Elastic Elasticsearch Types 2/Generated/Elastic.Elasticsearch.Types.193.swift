public import Elastic_Elasticsearch_Types_1
public import JSON

extension Elastic.Elasticsearch {
    public enum SecurityIndexPrivilege: Hashable, Sendable, JSON.Coded {
        indirect case choice(Elastic.Elasticsearch.SecurityIndexPrivilege.Choice)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SecurityIndexPrivilege.Choice {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "auto_configure": .autoConfigure
            case "create": .create
            case "create_doc": .createDoc
            case "create_index": .createIndex
            case "create_view": .createView
            case "cross_cluster_replication": .crossClusterReplication
            case "cross_cluster_replication_internal": .crossClusterReplicationInternal
            case "delete": .delete
            case "delete_index": .deleteIndex
            case "delete_view": .deleteView
            case "index": .index
            case "maintenance": .maintenance
            case "manage": .manage
            case "manage_data_stream_lifecycle": .manageDataStreamLifecycle
            case "manage_follow_index": .manageFollowIndex
            case "manage_ilm": .manageIlm
            case "manage_leader_index": .manageLeaderIndex
            case "manage_view": .manageView
            case "monitor": .monitor
            case "none": .none
            case "read": .read
            case "read_cross_cluster": .readCrossCluster
            case "read_view_metadata": .readViewMetadata
            case "view_index_metadata": .viewIndexMetadata
            case "write": .write
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .autoConfigure: "auto_configure"
        case .create: "create"
        case .createDoc: "create_doc"
        case .createIndex: "create_index"
        case .createView: "create_view"
        case .crossClusterReplication: "cross_cluster_replication"
        case .crossClusterReplicationInternal: "cross_cluster_replication_internal"
        case .delete: "delete"
        case .deleteIndex: "delete_index"
        case .deleteView: "delete_view"
        case .index: "index"
        case .maintenance: "maintenance"
        case .manage: "manage"
        case .manageDataStreamLifecycle: "manage_data_stream_lifecycle"
        case .manageFollowIndex: "manage_follow_index"
        case .manageIlm: "manage_ilm"
        case .manageLeaderIndex: "manage_leader_index"
        case .manageView: "manage_view"
        case .monitor: "monitor"
        case .none: "none"
        case .read: "read"
        case .readCrossCluster: "read_cross_cluster"
        case .readViewMetadata: "read_view_metadata"
        case .viewIndexMetadata: "view_index_metadata"
        case .write: "write"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.SecurityIndexPrivilege {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString
                    && [
                        .string("all"),
                        .string("auto_configure"),
                        .string("create"),
                        .string("create_doc"),
                        .string("create_index"),
                        .string("create_view"),
                        .string("cross_cluster_replication"),
                        .string("cross_cluster_replication_internal"),
                        .string("delete"),
                        .string("delete_index"),
                        .string("delete_view"),
                        .string("index"),
                        .string("maintenance"),
                        .string("manage"),
                        .string("manage_data_stream_lifecycle"),
                        .string("manage_follow_index"),
                        .string("manage_ilm"),
                        .string("manage_leader_index"),
                        .string("manage_view"),
                        .string("monitor"),
                        .string("none"),
                        .string("read"),
                        .string("read_cross_cluster"),
                        .string("read_view_metadata"),
                        .string("view_index_metadata"),
                        .string("write"),
                    ].contains(json)
                {
                    return .choice(try Elastic.Elasticsearch.SecurityIndexPrivilege.Choice.coder.parse(json: json))
                }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .choice(let value): try Elastic.Elasticsearch.SecurityIndexPrivilege.Choice.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SecurityIndexPrivilege {
    public enum Choice: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case autoConfigure
        case create
        case createDoc
        case createIndex
        case createView
        case crossClusterReplication
        case crossClusterReplicationInternal
        case delete
        case deleteIndex
        case deleteView
        case index
        case maintenance
        case manage
        case manageDataStreamLifecycle
        case manageFollowIndex
        case manageIlm
        case manageLeaderIndex
        case manageView
        case monitor
        case none
        case read
        case readCrossCluster
        case readViewMetadata
        case viewIndexMetadata
        case write
        case other(String)
    }
}
