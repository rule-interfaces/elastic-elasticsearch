import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RescoreVector: Hashable, Sendable, JSON.Coded {
        public var oversample: Double

        public init(oversample: Double) {
            self.oversample = oversample
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslBitmapTermsQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var value: String
        public var boost: Double?
        @Named("_name")
        public var name: String?

        public init(field: String, value: String, boost: Double? = nil, name: String? = nil) {
            self.field = field
            self.value = value
            self.boost = boost
            self.name = name
        }
    }
}
