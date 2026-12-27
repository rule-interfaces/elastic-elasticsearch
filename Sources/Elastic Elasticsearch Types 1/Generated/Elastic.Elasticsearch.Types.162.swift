public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesDataStreamTimestampField: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesReloadSearchAnalyzersReloadDetails: Hashable, Sendable, JSON.Coded {
        public var index: String
        public var reloadedAnalyzers: [String]
        public var reloadedNodeIds: [String]

        public init(index: String, reloadedAnalyzers: [String], reloadedNodeIds: [String]) {
            self.index = index
            self.reloadedAnalyzers = reloadedAnalyzers
            self.reloadedNodeIds = reloadedNodeIds
        }
    }
}
