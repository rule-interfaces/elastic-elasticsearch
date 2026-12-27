public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndicesSettingsSimilarityBoolean: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean.TypeValue

        public init() {
            self.type = .boolean
        }

        private init(type: Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean.TypeValue) {
            self.type = type
        }
    }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.IndicesSettingsSimilarityBoolean {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
