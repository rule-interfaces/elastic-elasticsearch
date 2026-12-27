public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct Definition: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public var definition: Elastic.Elasticsearch.Path.Ml.Model.Definition { .init(contract: contract, modelId: modelId) }
}
