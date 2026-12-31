public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NodesInfoNodeProcessInfo: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var mlockall: Bool
        public var refreshIntervalInMillis: Int64

        public init(id: Int64, mlockall: Bool, refreshIntervalInMillis: Int64) {
            self.id = id
            self.mlockall = mlockall
            self.refreshIntervalInMillis = refreshIntervalInMillis
        }
    }
}
