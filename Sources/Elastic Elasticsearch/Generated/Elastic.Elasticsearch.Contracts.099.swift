public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security.Saml {
    public struct Metadata: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Saml {
    public var metadata: Elastic.Elasticsearch.Path.Security.Saml.Metadata { .init(contract: contract) }
}
