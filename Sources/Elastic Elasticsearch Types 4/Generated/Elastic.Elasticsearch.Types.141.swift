import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SearchHit: Hashable, Sendable, JSON.Coded {
        @Named("_index")
        public var index: String
        @Named("_id")
        public var id: String?
        @Named("_score")
        public var score: Elastic.Elasticsearch.SearchHit.Score?
        @Named("_explanation")
        public var explanation: Elastic.Elasticsearch.ExplainExplanation?
        public var fields: [String: JSON]?
        public var highlight: [String: [String]]?
        public var innerHits: [String: Elastic.Elasticsearch.SearchInnerHitsResult]?
        public var matchedQueries: Elastic.Elasticsearch.SearchHit.MatchedQueries?
        @Named("_nested")
        public var nested: Elastic.Elasticsearch.SearchNestedIdentity?
        @Named("_ignored")
        public var ignored: [String]?
        public var ignoredFieldValues: [String: [JSON]]?
        @Named("_shard")
        public var shard: String?
        @Named("_node")
        public var node: String?
        @Named("_routing")
        public var routing: String?
        @Named("_source")
        public var source: JSON?
        @Named("_rank")
        public var rank: Int64?
        @Named("_seq_no")
        public var seqNo: Int64?
        @Named("_primary_term")
        public var primaryTerm: Int64?
        @Named("_version")
        public var version: Int64?
        public var sort: [Elastic.Elasticsearch.FieldValue]?

        public init(
            index: String,
            id: String? = nil,
            score: Elastic.Elasticsearch.SearchHit.Score? = nil,
            explanation: Elastic.Elasticsearch.ExplainExplanation? = nil,
            fields: [String: JSON]? = nil,
            highlight: [String: [String]]? = nil,
            innerHits: [String: Elastic.Elasticsearch.SearchInnerHitsResult]? = nil,
            matchedQueries: Elastic.Elasticsearch.SearchHit.MatchedQueries? = nil,
            nested: Elastic.Elasticsearch.SearchNestedIdentity? = nil,
            ignored: [String]? = nil,
            ignoredFieldValues: [String: [JSON]]? = nil,
            shard: String? = nil,
            node: String? = nil,
            routing: String? = nil,
            source: JSON? = nil,
            rank: Int64? = nil,
            seqNo: Int64? = nil,
            primaryTerm: Int64? = nil,
            version: Int64? = nil,
            sort: [Elastic.Elasticsearch.FieldValue]? = nil
        ) {
            self.index = index
            self.id = id
            self.score = score
            self.explanation = explanation
            self.fields = fields
            self.highlight = highlight
            self.innerHits = innerHits
            self.matchedQueries = matchedQueries
            self.nested = nested
            self.ignored = ignored
            self.ignoredFieldValues = ignoredFieldValues
            self.shard = shard
            self.node = node
            self.routing = routing
            self.source = source
            self.rank = rank
            self.seqNo = seqNo
            self.primaryTerm = primaryTerm
            self.version = version
            self.sort = sort
        }
    }
}

extension Elastic.Elasticsearch.SearchHit.Score {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .number(let value): try Double.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchHit.MatchedQueries {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(Double.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(Double.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.SearchHit {
    public enum Score: Hashable, Sendable, JSON.Coded {
        indirect case number(Double)
        indirect case text(String)
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.SearchHit {
    public enum MatchedQueries: Hashable, Sendable, JSON.Coded {
        indirect case list([String])
        indirect case object([String: Double])
        case other(JSON)
    }
}
