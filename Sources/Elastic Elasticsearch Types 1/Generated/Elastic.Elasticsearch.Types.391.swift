public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceTextContent: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceTextContent.TypeValue
        public var text: String

        public init(text: String) {
            self.text = text
            self.type = .text
        }

        private init(type: Elastic.Elasticsearch.InferenceTextContent.TypeValue, text: String) {
            self.type = type
            self.text = text
        }
    }
}

extension Elastic.Elasticsearch.InferenceTextContent.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceTextContent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case text
    }
}
