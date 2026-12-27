public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest {
    public struct Geoip: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public var geoip: Elastic.Elasticsearch.Path.Ingest.Geoip { .init(contract: contract) }
}
