public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Mvt: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mvt: Elastic.Elasticsearch.Path.Item.Mvt { .init(contract: contract, index: index) }
}
