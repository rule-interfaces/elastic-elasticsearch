public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct Realm: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var realm: Elastic.Elasticsearch.Path.Security.Realm { .init(contract: contract) }
}
