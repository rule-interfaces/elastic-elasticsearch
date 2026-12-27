public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Ingest: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var ingest: Elastic.Elasticsearch.Path.Ingest { .init(contract: contract) }
}
