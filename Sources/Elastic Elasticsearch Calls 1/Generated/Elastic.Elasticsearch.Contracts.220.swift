public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ingest {
    public struct IpLocation: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ingest {
    public var ipLocation: Elastic.Elasticsearch.Path.Ingest.IpLocation { .init(contract: contract) }
}
