public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceToolCall: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var function: Elastic.Elasticsearch.InferenceToolCallFunction
        public var type: String

        public init(id: String, function: Elastic.Elasticsearch.InferenceToolCallFunction, type: String) {
            self.id = id
            self.function = function
            self.type = type
        }
    }
}
