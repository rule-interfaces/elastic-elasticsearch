public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Inference {
    public struct DocumentExtraction: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Inference {
    public var documentExtraction: Elastic.Elasticsearch.Path.Inference.DocumentExtraction { .init(contract: contract) }
}
