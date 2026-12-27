public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageCounter: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var total: Int64

        public init(active: Int64, total: Int64) {
            self.active = active
            self.total = total
        }
    }
}
