public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Logstash: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var logstash: Elastic.Elasticsearch.Path.Logstash { .init(contract: contract) }
}
