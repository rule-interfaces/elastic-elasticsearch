public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceTextReasoningDetail: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceTextReasoningDetail.TypeValue
        public var format: String?
        public var id: String?
        public var index: Int64?
        public var signature: String?
        public var text: String?

        public init(format: String? = nil, id: String? = nil, index: Int64? = nil, signature: String? = nil, text: String? = nil) {
            self.format = format
            self.id = id
            self.index = index
            self.signature = signature
            self.text = text
            self.type = .reasoningText
        }

        private init(type: Elastic.Elasticsearch.InferenceTextReasoningDetail.TypeValue, format: String?, id: String?, index: Int64?, signature: String?, text: String?) {
            self.type = type
            self.format = format
            self.id = id
            self.index = index
            self.signature = signature
            self.text = text
        }
    }
}

extension Elastic.Elasticsearch.InferenceTextReasoningDetail.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceTextReasoningDetail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningText = "reasoning.text"
    }
}
