public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InferenceFileContentPart: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.InferenceFileContentPart.TypeValue
        public var file: Elastic.Elasticsearch.InferenceFileContent

        public init(file: Elastic.Elasticsearch.InferenceFileContent) {
            self.file = file
            self.type = .file
        }

        private init(type: Elastic.Elasticsearch.InferenceFileContentPart.TypeValue, file: Elastic.Elasticsearch.InferenceFileContent) {
            self.type = type
            self.file = file
        }
    }
}

extension Elastic.Elasticsearch.InferenceFileContentPart.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.InferenceFileContentPart {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case file
    }
}
