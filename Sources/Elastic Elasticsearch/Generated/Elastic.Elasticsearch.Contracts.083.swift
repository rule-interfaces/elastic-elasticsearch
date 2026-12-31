public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct Oauth2: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var oauth2: Elastic.Elasticsearch.Path.Security.Oauth2 { .init(contract: contract) }
}
