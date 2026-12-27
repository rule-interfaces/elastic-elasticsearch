public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceSummaryReasoningDetail: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceSummaryReasoningDetail.TypeValue
        public var summary: String
        public var format: String?
        public var id: String?
        public var index: Int64?

        public init(summary: String, format: String? = nil, id: String? = nil, index: Int64? = nil) {
            self.summary = summary
            self.format = format
            self.id = id
            self.index = index
            self.type = .reasoningSummary
        }

        private init(type: Elastic.Elasticsearch.InferenceSummaryReasoningDetail.TypeValue, summary: String, format: String?, id: String?, index: Int64?) {
            self.type = type
            self.summary = summary
            self.format = format
            self.id = id
            self.index = index
        }
    }
}

extension Elastic.Elasticsearch.InferenceSummaryReasoningDetail.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceSummaryReasoningDetail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningSummary = "reasoning.summary"
    }
}
