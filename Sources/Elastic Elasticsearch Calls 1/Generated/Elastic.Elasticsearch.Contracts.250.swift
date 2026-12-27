public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct Results: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public var results: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Results { .init(contract: contract, jobId: jobId) }
}
