public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformGetTransformStatsTransformHealthIssue: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var issue: String
        public var count: Int64
        public var details: String?
        public var firstOccurrence: Int64?
        public var firstOccurenceString: Elastic.Elasticsearch.DateTime?

        public init(type: String, issue: String, count: Int64, details: String? = nil, firstOccurrence: Int64? = nil, firstOccurenceString: Elastic.Elasticsearch.DateTime? = nil) {
            self.type = type
            self.issue = issue
            self.count = count
            self.details = details
            self.firstOccurrence = firstOccurrence
            self.firstOccurenceString = firstOccurenceString
        }
    }
}
