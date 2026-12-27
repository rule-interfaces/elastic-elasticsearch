public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct Enroll: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var enroll: Elastic.Elasticsearch.Path.Security.Enroll { .init(contract: contract) }
}
