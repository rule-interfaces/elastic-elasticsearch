public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct UserStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let user: String
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public func user(_ user: String) -> Elastic.Elasticsearch.Path.Security.UserStep { .init(contract: contract, user: user) }
}
