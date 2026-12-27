public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeInfoSettingsCluster: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var election: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsClusterElection
        public var routing: Elastic.Elasticsearch.IndicesIndexRouting?
        public var initialMasterNodes: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster.InitialMasterNodes?
        public var deprecationIndexing: Elastic.Elasticsearch.NodesInfoDeprecationIndexing?

        public init(
            name: String,
            election: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsClusterElection,
            routing: Elastic.Elasticsearch.IndicesIndexRouting? = nil,
            initialMasterNodes: Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster.InitialMasterNodes? = nil,
            deprecationIndexing: Elastic.Elasticsearch.NodesInfoDeprecationIndexing? = nil
        ) {
            self.name = name
            self.election = election
            self.routing = routing
            self.initialMasterNodes = initialMasterNodes
            self.deprecationIndexing = deprecationIndexing
        }
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster.InitialMasterNodes {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.NodesInfoNodeInfoSettingsCluster {
    public enum InitialMasterNodes: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case text(String)
        case other(JSON)
    }
}
