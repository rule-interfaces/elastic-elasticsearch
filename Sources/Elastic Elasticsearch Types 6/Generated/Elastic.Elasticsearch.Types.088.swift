public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MappingMatchOnlyTextProperty: Hashable, Sendable, JSON.Coded {
        public let type: Elastic.Elasticsearch.MappingMatchOnlyTextProperty.TypeValue
        public var fields: [String: Elastic.Elasticsearch.MappingProperty]?
        public var meta: [String: String]?
        public var copyTo: Elastic.Elasticsearch.Fields?

        public init(fields: [String: Elastic.Elasticsearch.MappingProperty]? = nil, meta: [String: String]? = nil, copyTo: Elastic.Elasticsearch.Fields? = nil) {
            self.fields = fields
            self.meta = meta
            self.copyTo = copyTo
            self.type = .matchOnlyText
        }

        private init(
            type: Elastic.Elasticsearch.MappingMatchOnlyTextProperty.TypeValue,
            fields: [String: Elastic.Elasticsearch.MappingProperty]?,
            meta: [String: String]?,
            copyTo: Elastic.Elasticsearch.Fields?
        ) {
            self.type = type
            self.fields = fields
            self.meta = meta
            self.copyTo = copyTo
        }
    }
}

extension Elastic.Elasticsearch.MappingMatchOnlyTextProperty.TypeValue {
    public var description: String { rawValue }
}

extension Elastic.Elasticsearch.MappingMatchOnlyTextProperty {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case matchOnlyText = "match_only_text"
    }
}
