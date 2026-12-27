public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCacheControl: Hashable, Sendable, JSON.Coded {
        public var type: String?
        public var ttl: Elastic.Elasticsearch.Duration?

        public init(type: String? = nil, ttl: Elastic.Elasticsearch.Duration? = nil) {
            self.type = type
            self.ttl = ttl
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCompletionTool: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var function: Elastic.Elasticsearch.InferenceCompletionToolFunction

        public init(type: String, function: Elastic.Elasticsearch.InferenceCompletionToolFunction) {
            self.type = type
            self.function = function
        }
    }
}
