public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageRealmCache: Hashable, Sendable, JSON.Coded {
        public var size: Int64

        public init(size: Int64) {
            self.size = size
        }
    }
}
