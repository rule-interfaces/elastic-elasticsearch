public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Security {
    public struct CrossCluster: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var crossCluster: Elastic.Elasticsearch.Path.Security.CrossCluster { .init(contract: contract) }
}
