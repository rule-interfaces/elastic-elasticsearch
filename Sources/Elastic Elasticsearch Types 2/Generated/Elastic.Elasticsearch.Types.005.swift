public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlicedScroll: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var max: Int64
        public var field: String?

        public init(id: String, max: Int64, field: String? = nil) {
            self.id = id
            self.max = max
            self.field = field
        }
    }
}
