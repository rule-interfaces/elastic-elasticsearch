public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GraphHop: Hashable, Sendable, JSON.Coded {
        public var vertices: [Elastic.Elasticsearch.GraphVertexDefinition]
        public var connections: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.GraphHop>?
        public var query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>?

        public init(
            vertices: [Elastic.Elasticsearch.GraphVertexDefinition],
            connections: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.GraphHop>? = nil,
            query: Elastic.Elasticsearch.Indirect<Elastic.Elasticsearch.QueryDslQueryContainer>? = nil
        ) {
            self.vertices = vertices
            self.connections = connections
            self.query = query
        }
    }
}
