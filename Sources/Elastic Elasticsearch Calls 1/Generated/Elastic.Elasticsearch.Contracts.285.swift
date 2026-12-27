public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model {
    public struct Deployment: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model {
    public var deployment: Elastic.Elasticsearch.Path.Ml.Model.Deployment { .init(contract: contract, modelId: modelId) }
}
