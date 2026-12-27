import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AggregationsTopHitsAggregation: Hashable, Sendable, JSON.Coded {
        public var field: String?
        public var missing: Elastic.Elasticsearch.AggregationsMissing?
        public var script: Elastic.Elasticsearch.Script?
        public var docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var explain: Bool?
        public var fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]?
        public var from: Int64?
        public var highlight: Elastic.Elasticsearch.SearchHighlight?
        public var scriptFields: [String: Elastic.Elasticsearch.ScriptField]?
        public var size: Int64?
        public var sort: Elastic.Elasticsearch.Sort?
        @Named("_source")
        public var source: Elastic.Elasticsearch.SearchSourceConfig?
        public var storedFields: Elastic.Elasticsearch.Fields?
        public var trackScores: Bool?
        public var version: Bool?
        public var seqNoPrimaryTerm: Bool?

        public init(
            field: String? = nil,
            missing: Elastic.Elasticsearch.AggregationsMissing? = nil,
            script: Elastic.Elasticsearch.Script? = nil,
            docvalueFields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            explain: Bool? = nil,
            fields: [Elastic.Elasticsearch.QueryDslFieldAndFormat]? = nil,
            from: Int64? = nil,
            highlight: Elastic.Elasticsearch.SearchHighlight? = nil,
            scriptFields: [String: Elastic.Elasticsearch.ScriptField]? = nil,
            size: Int64? = nil,
            sort: Elastic.Elasticsearch.Sort? = nil,
            source: Elastic.Elasticsearch.SearchSourceConfig? = nil,
            storedFields: Elastic.Elasticsearch.Fields? = nil,
            trackScores: Bool? = nil,
            version: Bool? = nil,
            seqNoPrimaryTerm: Bool? = nil
        ) {
            self.field = field
            self.missing = missing
            self.script = script
            self.docvalueFields = docvalueFields
            self.explain = explain
            self.fields = fields
            self.from = from
            self.highlight = highlight
            self.scriptFields = scriptFields
            self.size = size
            self.sort = sort
            self.source = source
            self.storedFields = storedFields
            self.trackScores = trackScores
            self.version = version
            self.seqNoPrimaryTerm = seqNoPrimaryTerm
        }
    }
}
