public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct ModelAliases: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public var modelAliases: Elastic.Elasticsearch.Path.Ml.Model.ModelAliases { .init(contract: contract, modelId: modelId) }
}
