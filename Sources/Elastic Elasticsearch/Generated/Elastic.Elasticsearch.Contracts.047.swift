public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct Security: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var security: Elastic.Elasticsearch.Path.Security { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security {
    public struct Profile: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var profile: Elastic.Elasticsearch.Path.Security.Profile { .init(contract: contract) }
}
