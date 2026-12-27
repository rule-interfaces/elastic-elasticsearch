public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Mapping {
    public struct Field: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Mapping {
    public var field: Elastic.Elasticsearch.Path.Mapping.Field { .init(contract: contract) }
}
