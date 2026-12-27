public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphVertexDefinition: Hashable, Sendable, JSON.Coded {
        public var field: String
        public var exclude: [String]?
        public var include: [Elastic.Elasticsearch.GraphVertexInclude]?
        public var minDocCount: Int64?
        public var shardMinDocCount: Int64?
        public var size: Int64?

        public init(
            field: String,
            exclude: [String]? = nil,
            include: [Elastic.Elasticsearch.GraphVertexInclude]? = nil,
            minDocCount: Int64? = nil,
            shardMinDocCount: Int64? = nil,
            size: Int64? = nil
        ) {
            self.field = field
            self.exclude = exclude
            self.include = include
            self.minDocCount = minDocCount
            self.shardMinDocCount = shardMinDocCount
            self.size = size
        }
    }
}
