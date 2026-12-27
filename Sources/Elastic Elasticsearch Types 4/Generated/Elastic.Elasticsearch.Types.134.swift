import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslMoreLikeThisQuery: Hashable, Sendable, JSON.Coded {
        public var like: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Like
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var analyzer: String?
        public var boostTerms: Double?
        public var failOnUnsupportedField: Bool?
        public var fields: [String]?
        public var include: Bool?
        public var maxDocFreq: Int64?
        public var maxQueryTerms: Int64?
        public var maxWordLength: Int64?
        public var minDocFreq: Int64?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var minTermFreq: Int64?
        public var minWordLength: Int64?
        public var stopWords: [String]?
        public var unlike: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Unlike?

        public init(
            like: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Like,
            boost: Double? = nil,
            name: String? = nil,
            analyzer: String? = nil,
            boostTerms: Double? = nil,
            failOnUnsupportedField: Bool? = nil,
            fields: [String]? = nil,
            include: Bool? = nil,
            maxDocFreq: Int64? = nil,
            maxQueryTerms: Int64? = nil,
            maxWordLength: Int64? = nil,
            minDocFreq: Int64? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            minTermFreq: Int64? = nil,
            minWordLength: Int64? = nil,
            stopWords: [String]? = nil,
            unlike: Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Unlike? = nil
        ) {
            self.like = like
            self.boost = boost
            self.name = name
            self.analyzer = analyzer
            self.boostTerms = boostTerms
            self.failOnUnsupportedField = failOnUnsupportedField
            self.fields = fields
            self.include = include
            self.maxDocFreq = maxDocFreq
            self.maxQueryTerms = maxQueryTerms
            self.maxWordLength = maxWordLength
            self.minDocFreq = minDocFreq
            self.minimumShouldMatch = minimumShouldMatch
            self.minTermFreq = minTermFreq
            self.minWordLength = minWordLength
            self.stopWords = stopWords
            self.unlike = unlike
        }
    }
}

extension Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Like {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .any(try Elastic.Elasticsearch.QueryDslLike.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslLike.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.QueryDslLike.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslLike.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMoreLikeThisQuery.Unlike {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString || json.isObject { return .any(try Elastic.Elasticsearch.QueryDslLike.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslLike.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .any(let value): try Elastic.Elasticsearch.QueryDslLike.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslLike.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.QueryDslMoreLikeThisQuery {
    public enum Like: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.QueryDslLike)
        indirect case list([Elastic.Elasticsearch.QueryDslLike])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.QueryDslMoreLikeThisQuery {
    public enum Unlike: Hashable, Sendable, JSON.Coded {
        indirect case any(Elastic.Elasticsearch.QueryDslLike)
        indirect case list([Elastic.Elasticsearch.QueryDslLike])
        case other(JSON)
    }
}
