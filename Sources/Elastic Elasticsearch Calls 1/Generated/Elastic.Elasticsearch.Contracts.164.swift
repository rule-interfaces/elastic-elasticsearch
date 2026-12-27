public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public struct SimulateIndex: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public var simulateIndex: Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex { .init(contract: contract) }
}
