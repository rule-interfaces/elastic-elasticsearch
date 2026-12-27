public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct ChatCompletion: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var chatCompletion: Elastic.Elasticsearch.Path.Inference.ChatCompletion { .init(contract: contract) }
}
