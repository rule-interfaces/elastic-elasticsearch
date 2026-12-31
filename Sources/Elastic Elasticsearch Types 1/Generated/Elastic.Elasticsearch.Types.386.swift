public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSegmentsSegmentSort: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var reverse: Bool
        public var mode: String?
        public var missing: String?

        public init(field: String, reverse: Bool, mode: String? = nil, missing: String? = nil) {
            self.field = field
            self.reverse = reverse
            self.mode = mode
            self.missing = missing
        }
    }
}
