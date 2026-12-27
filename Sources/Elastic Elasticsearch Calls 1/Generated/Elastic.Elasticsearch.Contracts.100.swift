public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Enrich: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var enrich: Elastic.Elasticsearch.Path.Enrich { .init(contract: contract) }
}
