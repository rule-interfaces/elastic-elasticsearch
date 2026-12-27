import Coder_Macros
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnQuery: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var boost: Double?
        @Named("_name")
        public var name: String?
        public var queryVector: Elastic.Elasticsearch.QueryVector?
        public var queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder?
        public var numCandidates: Int64?
        public var visitPercentage: Double?
        public var k: Int64?
        public var filter: Elastic.Elasticsearch.KnnQuery.Filter?
        public var similarity: Double?
        public var rescoreVector: Elastic.Elasticsearch.RescoreVector?

        public init(
            field: String,
            boost: Double? = nil,
            name: String? = nil,
            queryVector: Elastic.Elasticsearch.QueryVector? = nil,
            queryVectorBuilder: Elastic.Elasticsearch.QueryVectorBuilder? = nil,
            numCandidates: Int64? = nil,
            visitPercentage: Double? = nil,
            k: Int64? = nil,
            filter: Elastic.Elasticsearch.KnnQuery.Filter? = nil,
            similarity: Double? = nil,
            rescoreVector: Elastic.Elasticsearch.RescoreVector? = nil
        ) {
            self.field = field
            self.boost = boost
            self.name = name
            self.queryVector = queryVector
            self.queryVectorBuilder = queryVectorBuilder
            self.numCandidates = numCandidates
            self.visitPercentage = visitPercentage
            self.k = k
            self.filter = filter
            self.similarity = similarity
            self.rescoreVector = rescoreVector
        }
    }
}

extension Elastic.Elasticsearch.KnnQuery.Filter {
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

extension Elastic.Elasticsearch.KnnQuery {
    public enum Filter: Hashable, Sendable, JSON.Coded {
        indirect case queryDslQueryContainer(Elastic.Elasticsearch.QueryDslQueryContainer)
        indirect case list([Elastic.Elasticsearch.QueryDslQueryContainer])
        case other(JSON)
    }
}
