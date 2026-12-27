public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KnnEvalKnnEvalQueryVector: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var queryVector: Elastic.Elasticsearch.QueryVector

        public init(id: String, queryVector: Elastic.Elasticsearch.QueryVector) {
            self.id = id
            self.queryVector = queryVector
        }
    }
}
