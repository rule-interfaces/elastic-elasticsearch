public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceChatCompletionToolCallFunction: Hashable, Sendable, JSON.Coded {
        public var arguments: String?
        public var name: String?

        public init(arguments: String? = nil, name: String? = nil) {
            self.arguments = arguments
            self.name = name
        }
    }
}
