public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageQuery: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var failed: Int64?
        public var paging: Int64?
        public var total: Int64?

        public init(count: Int64? = nil, failed: Int64? = nil, paging: Int64? = nil, total: Int64? = nil) {
            self.count = count
            self.failed = failed
            self.paging = paging
            self.total = total
        }
    }
}
