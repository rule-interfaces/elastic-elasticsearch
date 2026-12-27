import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryDslCombinedFieldsQuery: Hashable, Sendable, JSON.Coded {
        public var fields: [String]
        public var query: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var autoGenerateSynonymsPhraseQuery: Bool?
        public var `operator`: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.Operator?
        public var minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch?
        public var zeroTermsQuery: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.ZeroTermsQuery?

        public init(
            fields: [String],
            query: String,
            boost: Double? = nil,
            name: String? = nil,
            autoGenerateSynonymsPhraseQuery: Bool? = nil,
            operator: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.Operator? = nil,
            minimumShouldMatch: Elastic.Elasticsearch.MinimumShouldMatch? = nil,
            zeroTermsQuery: Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.ZeroTermsQuery? = nil
        ) {
            self.fields = fields
            self.query = query
            self.boost = boost
            self.name = name
            self.autoGenerateSynonymsPhraseQuery = autoGenerateSynonymsPhraseQuery
            self.`operator` = `operator`
            self.minimumShouldMatch = minimumShouldMatch
            self.zeroTermsQuery = zeroTermsQuery
        }
    }
}

extension Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "or": .or
            case "and": .and
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .or: "or"
        case .and: "and"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslCombinedFieldsQuery.ZeroTermsQuery {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.QueryDslCombinedFieldsQuery {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case or
        case and
        case other(String)
    }
}

extension Elastic.Elasticsearch.QueryDslCombinedFieldsQuery {
    public enum ZeroTermsQuery: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case all
        case other(String)
    }
}
