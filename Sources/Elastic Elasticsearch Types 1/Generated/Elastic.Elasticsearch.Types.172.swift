public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceRateLimitSetting: Hashable, Sendable, JSON.Coded {
        public var requestsPerMinute: Int64?

        public init(requestsPerMinute: Int64? = nil) {
            self.requestsPerMinute = requestsPerMinute
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceCustomRequestParams: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
