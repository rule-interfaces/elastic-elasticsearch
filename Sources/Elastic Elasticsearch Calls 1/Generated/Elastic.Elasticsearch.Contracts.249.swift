public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct ModelSnapshots: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public var modelSnapshots: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.ModelSnapshots { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.ModelSnapshots {
    public func get(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery2,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.GetJobIdQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.GetJobIdQuery {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.get(jobId: self.jobId, query, request)
    }

    public func create(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.ModelSnapshots.Reply.Create {
        try await self.contract.ml.anomalyDetectors.modelSnapshots.create(jobId: self.jobId, query, request)
    }
}
