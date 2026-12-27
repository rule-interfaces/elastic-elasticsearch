public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Cluster.Stats {
    public struct Nodes: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cluster.Stats {
    public var nodes: Elastic.Elasticsearch.Path.Cluster.Stats.Nodes { .init(contract: contract) }
}
