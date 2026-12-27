public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest {
    public struct Processor: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public var processor: Elastic.Elasticsearch.Path.Ingest.Processor { .init(contract: contract) }
}
