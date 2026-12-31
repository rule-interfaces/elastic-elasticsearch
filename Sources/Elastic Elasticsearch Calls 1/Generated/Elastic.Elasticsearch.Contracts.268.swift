public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics {
    public var preview: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Preview { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Preview {
    public func get(
        config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.GetRequest {
        try await self.contract.ml.dataFrame.analytics.preview.get(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetRequest(config: config))
    }

    public func callAsFunction(
        config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.CallAsFunctionRequest {
        try await self.contract.ml.dataFrame.analytics.preview(ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionRequest(config: config))
    }
}
