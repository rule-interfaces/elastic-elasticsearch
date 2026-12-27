public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionToolCall: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var type: String
        public var id: String?
        public var function: Elastic.Elasticsearch.InferenceChatCompletionToolCallFunction?

        public init(index: Int64, type: String, id: String? = nil, function: Elastic.Elasticsearch.InferenceChatCompletionToolCallFunction? = nil) {
            self.index = index
            self.type = type
            self.id = id
            self.function = function
        }
    }
}
