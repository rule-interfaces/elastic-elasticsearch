public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesValidateQueryIndicesValidationExplanation: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var error: String?
        public var explanation: String?
        public var index: String?
        public var shard: Int64?

        public init(valid: Bool, error: String? = nil, explanation: String? = nil, index: String? = nil, shard: Int64? = nil) {
            self.valid = valid
            self.error = error
            self.explanation = explanation
            self.index = index
            self.shard = shard
        }
    }
}
