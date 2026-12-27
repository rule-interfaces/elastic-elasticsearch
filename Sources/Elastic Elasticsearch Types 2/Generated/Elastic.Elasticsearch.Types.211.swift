public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageEsqlQueries: Hashable, Sendable, JSON.Coded {
        public var total: Int64
        public var failed: Int64

        public init(total: Int64, failed: Int64) {
            self.total = total
            self.failed = failed
        }
    }
}
