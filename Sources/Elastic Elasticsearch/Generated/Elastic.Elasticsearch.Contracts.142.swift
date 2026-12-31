public import Elastic_Elasticsearch_Calls_1

extension Elastic.Elasticsearch.Path {
    public struct TextStructure: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var textStructure: Elastic.Elasticsearch.Path.TextStructure { .init(contract: contract) }
}
