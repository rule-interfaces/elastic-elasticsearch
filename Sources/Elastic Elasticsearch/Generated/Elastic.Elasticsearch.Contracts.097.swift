public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct Oidc: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var oidc: Elastic.Elasticsearch.Path.Security.Oidc { .init(contract: contract) }
}
