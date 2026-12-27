import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchInnerHits: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var size: Int64?
        public var from: Int64?
        public var collapse: Elastic.Elasticsearch.SearchFieldCollapse?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var explain: Bool?
        public var highlight: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchHighlight>?
        public var ignoreUnmapped: Bool?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?
        public var seqNoPrimaryTerm: Bool?
        public var field: [String]?
        public var fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var sort: Elastic.Elasticsearch.Sort?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var storedFields: Elastic.Elasticsearch.Fields?
        public var trackScores: Bool?
        public var version: Bool?

        public init(
            name: String? = nil,
            size: Int64? = nil,
            from: Int64? = nil,
            collapse: Elastic.Elasticsearch.SearchFieldCollapse? = nil,
            docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            explain: Bool? = nil,
            highlight: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.SearchHighlight>? = nil,
            ignoreUnmapped: Bool? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
            seqNoPrimaryTerm: Bool? = nil,
            field: [String]? = nil,
            fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            storedFields: Elastic.Elasticsearch.Fields? = nil,
            trackScores: Bool? = nil,
            version: Bool? = nil
        ) {
            self.name = name
            self.size = size
            self.from = from
            self.collapse = collapse
            self.docvalueFields = docvalueFields
            self.explain = explain
            self.highlight = highlight
            self.ignoreUnmapped = ignoreUnmapped
            self.scriptFields = scriptFields
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
            self.field = field
            self.fields = fields
            self.sort = sort
            self.source = source
            self.storedFields = storedFields
            self.trackScores = trackScores
            self.version = version
        }
    }
}
