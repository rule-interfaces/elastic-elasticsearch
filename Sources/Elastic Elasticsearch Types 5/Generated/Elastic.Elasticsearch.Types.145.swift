import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinearRetriever: Hashable, Sendable, JSON.Coded {
        public var filter: Elastic.Elasticsearch.LinearRetriever.Filter?
        public var minScore: Double?
        @Named("_name")
        public var name: String?
        public var retrievers: [Elastic.Elasticsearch.InnerRetriever]?
        public var rankWindowSize: Int64?
        public var query: String?
        public var fields: [String]?
        public var normalizer: Elastic.Elasticsearch.LinearRetriever.Normalizer?

        public init(
            filter: Elastic.Elasticsearch.LinearRetriever.Filter? = nil,
            minScore: Double? = nil,
            name: String? = nil,
            retrievers: [Elastic.Elasticsearch.InnerRetriever]? = nil,
            rankWindowSize: Int64? = nil,
            query: String? = nil,
            fields: [String]? = nil,
            normalizer: Elastic.Elasticsearch.LinearRetriever.Normalizer? = nil
        ) {
            self.filter = filter
            self.minScore = minScore
            self.name = name
            self.retrievers = retrievers
            self.rankWindowSize = rankWindowSize
            self.query = query
            self.fields = fields
            self.normalizer = normalizer
        }
    }
}

extension Elastic.Elasticsearch.LinearRetriever.Filter {
    public static var coder: Elastic.Elasticsearch.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .queryDslQueryContainer(try Elastic.Elasticsearch.QueryDslQueryContainer.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .queryDslQueryContainer(let value): try Elastic.Elasticsearch.QueryDslQueryContainer.coder.json(value)
                case .list(let value): try JSON.Array(Elastic.Elasticsearch.QueryDslQueryContainer.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Elastic.Elasticsearch.LinearRetriever.Normalizer {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "minmax": .minmax
            case "l2_norm": .l2Norm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .minmax: "minmax"
        case .l2Norm: "l2_norm"
        case .other(let value): value
        }
    }
}

extension Elastic.Elasticsearch.LinearRetriever {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}

extension Elastic.Elasticsearch.LinearRetriever {
    public enum Normalizer: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case minmax
        case l2Norm
        case other(String)
    }
}
