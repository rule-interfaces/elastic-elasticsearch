public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct Forecast: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public var forecast: Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Forecast { .init(contract: contract, jobId: jobId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.Forecast {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.Reply.CallAsFunction {
        try await self.contract.ml.anomalyDetectors.forecast(jobId: self.jobId, query, request)
    }

    public func delete(allowNoForecasts: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.anomalyDetectors.forecast.delete(
            jobId: self.jobId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdQuery(allowNoForecasts: allowNoForecasts, timeout: timeout)
        )
    }
}
