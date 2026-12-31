public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RRFRetrieverComponent: Hashable, Sendable, JSON.Coded {
        public var retriever: Elastic.Elasticsearch.RetrieverContainer
        public var weight: Double?

        @inline(never)
        public init(retriever: Elastic.Elasticsearch.RetrieverContainer, weight: Double? = nil) {
            self.retriever = retriever
            self.weight = weight
        }
    }
}
