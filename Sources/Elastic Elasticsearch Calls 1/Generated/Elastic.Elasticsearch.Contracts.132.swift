public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Move: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var move: Elastic.Elasticsearch.Path.Ilm.Move { .init(contract: contract) }
}
