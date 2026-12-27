public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public struct Cache: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let modelId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.Model.Deployment {
    public var cache: Elastic.Elasticsearch.Path.Ml.Model.Deployment.Cache { .init(contract: contract, modelId: modelId) }
}
