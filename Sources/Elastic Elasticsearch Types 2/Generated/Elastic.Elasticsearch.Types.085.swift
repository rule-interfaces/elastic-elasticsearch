public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageDataStreams: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var dataStreams: Int64
        public var indicesCount: Int64

        public init(available: Bool, enabled: Bool, dataStreams: Int64, indicesCount: Int64) {
            self.available = available
            self.enabled = enabled
            self.dataStreams = dataStreams
            self.indicesCount = indicesCount
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct XpackUsageFlattened: Hashable, Sendable, JSON.Coded {
        public var available: Bool
        public var enabled: Bool
        public var fieldCount: Int64

        public init(available: Bool, enabled: Bool, fieldCount: Int64) {
            self.available = available
            self.enabled = enabled
            self.fieldCount = fieldCount
        }
    }
}
