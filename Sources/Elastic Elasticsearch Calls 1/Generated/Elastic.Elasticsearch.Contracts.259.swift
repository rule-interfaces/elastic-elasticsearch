import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public struct ForecastStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let jobId: String
        package let forecastId: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item {
    public func forecast(_ forecastId: String) -> Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.ForecastStep { .init(contract: contract, jobId: jobId, forecastId: forecastId) }
}

extension Elastic.Elasticsearch.Path.Ml.AnomalyDetectors.Item.ForecastStep {
    public func delete(allowNoForecasts: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ml.anomalyDetectors.forecast.delete(
            jobId: self.jobId,
            forecastId: self.forecastId,
            ElasticElasticsearchContracts5.Ml.AnomalyDetectors.Forecast.RequestValues.DeleteJobIdForecastIdQuery(allowNoForecasts: allowNoForecasts, timeout: timeout)
        )
    }
}
