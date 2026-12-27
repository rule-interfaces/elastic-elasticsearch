public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionToolChoice: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: Elastic.Elasticsearch.InferenceCompletionToolChoiceFunction

        public init(type: String, function: Elastic.Elasticsearch.InferenceCompletionToolChoiceFunction) {
            self.type = type
            self.function = function
        }
    }
}
