import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MgetMultiGetError: Hashable, Sendable, JSON.Coded {
        public var error: Elastic.Elasticsearch.ErrorCause
        @Named("_id")
        public var id: String
        @Named("_index")
        public var index: String

        public init(error: Elastic.Elasticsearch.ErrorCause, id: String, index: String) {
            self.error = error
            self.id = id
            self.index = index
        }
    }
}
