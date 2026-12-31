public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct Streams: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var streams: Elastic.Elasticsearch.Path.Streams { .init(contract: contract) }
}
