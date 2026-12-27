import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnSearch: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var queryVector: Elastic.Elasticsearch.QueryVector?
        public var queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder?
        public var k: Int64?
        public var numCandidates: Int64?
        public var visitPercentage: Double?
        public var boost: Double?
        public var filter: Elastic.Elasticsearch.KnnSearch.Filter?
        public var similarity: Double?
        public var innerHits: Elastic.Elasticsearch.SearchInnerHits?
        public var rescoreVector: Elastic.Elasticsearch.RescoreVector?
        @Named("_name")
        public var name: String?

        public init(
            field: String,
            queryVector: Elastic.Elasticsearch.QueryVector? = nil,
            queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder? = nil,
            k: Int64? = nil,
            numCandidates: Int64? = nil,
            visitPercentage: Double? = nil,
            boost: Double? = nil,
            filter: Elastic.Elasticsearch.KnnSearch.Filter? = nil,
            similarity: Double? = nil,
            innerHits: Elastic.Elasticsearch.SearchInnerHits? = nil,
            rescoreVector: Elastic.Elasticsearch.RescoreVector? = nil,
            name: String? = nil
        ) {
            self.field = field
            self.queryVector = queryVector
            self.queryVectorBuilder = queryVectorBuilder
            self.k = k
            self.numCandidates = numCandidates
            self.visitPercentage = visitPercentage
            self.boost = boost
            self.filter = filter
            self.similarity = similarity
            self.innerHits = innerHits
            self.rescoreVector = rescoreVector
            self.name = name
        }
    }
}

extension Elastic.Elasticsearch.KnnSearch.Filter {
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

extension Elastic.Elasticsearch.KnnSearch {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
