public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.DataStream {
    public struct Promote: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public var promote: Elastic.Elasticsearch.Path.DataStream.Promote { .init(contract: contract) }
}
