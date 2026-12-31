public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct Saml: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var saml: Elastic.Elasticsearch.Path.Security.Saml { .init(contract: contract) }
}
