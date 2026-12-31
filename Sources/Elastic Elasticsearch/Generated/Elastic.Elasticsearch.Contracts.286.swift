public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public struct Field: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public var field: Elastic.Elasticsearch.Path.Item.Mapping.Field { .init(contract: contract, index: index) }
}
