public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageBase: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool

        public init(available: Bool, enabled: Bool) {
            self.available = available
            self.enabled = enabled
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageArchive: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var indicesCount: Int64

        public init(available: Bool, enabled: Bool, indicesCount: Int64) {
            self.available = available
            self.enabled = enabled
            self.indicesCount = indicesCount
        }
    }
}
