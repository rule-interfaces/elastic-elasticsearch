public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TextStructureTestGrokPatternMatchedText: Hashable, Sendable, JSON.Coded {
        public var matched: Bool
        public var fields: [String: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedField]]?

        public init(matched: Bool, fields: [String: [Elastic.Elasticsearch.TextStructureTestGrokPatternMatchedField]]? = nil) {
            self.matched = matched
            self.fields = fields
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TransformDestination: Hashable, Sendable, JSON.Coded {
        public var index: String?
        public var aliases: [Elastic.Elasticsearch.TransformDestinationAlias]?
        public var pipeline: String?

        public init(index: String? = nil, aliases: [Elastic.Elasticsearch.TransformDestinationAlias]? = nil, pipeline: String? = nil) {
            self.index = index
            self.aliases = aliases
            self.pipeline = pipeline
        }
    }
}
