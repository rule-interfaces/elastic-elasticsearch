public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceEncryptedReasoningDetail: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceEncryptedReasoningDetail.TypeValue
        public var data: String
        public var format: String?
        public var id: String?
        public var index: Int64?

        public init(data: String, format: String? = nil, id: String? = nil, index: Int64? = nil) {
            self.data = data
            self.format = format
            self.id = id
            self.index = index
            self.type = .reasoningEncrypted
        }

        private init(type: Elastic.Elasticsearch.InferenceEncryptedReasoningDetail.TypeValue, data: String, format: String?, id: String?, index: Int64?) {
            self.type = type
            self.data = data
            self.format = format
            self.id = id
            self.index = index
        }
    }
}

extension Elastic.Elasticsearch.InferenceEncryptedReasoningDetail.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceEncryptedReasoningDetail {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reasoningEncrypted = "reasoning.encrypted"
    }
}
