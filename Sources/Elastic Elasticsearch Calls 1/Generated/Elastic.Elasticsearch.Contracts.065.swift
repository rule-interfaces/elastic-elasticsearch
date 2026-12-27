public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Cluster: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var cluster: Elastic.Elasticsearch.Path.Cluster { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public struct Allocation: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster {
    public var allocation: Elastic.Elasticsearch.Path.Cluster.Allocation { .init(contract: contract) }
}
