public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Ingest.Item { .init(contract: contract, index: index) }
}
