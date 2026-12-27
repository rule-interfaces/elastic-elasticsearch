public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionInferenceResult: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var model: String
        public var object: String
        public var choices: [Elastic.Elasticsearch.InferenceChatCompletionChoice]?
        public var usage: Elastic.Elasticsearch.InferenceChatCompletionUsage?

        public init(
            id: String,
            model: String,
            object: String,
            choices: [Elastic.Elasticsearch.InferenceChatCompletionChoice]? = nil,
            usage: Elastic.Elasticsearch.InferenceChatCompletionUsage? = nil
        ) {
            self.id = id
            self.model = model
            self.object = object
            self.choices = choices
            self.usage = usage
        }
    }
}
