public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public struct Preview: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public var preview: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Preview { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Preview {
    public func get(
        config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.GetId {
        try await self.contract.ml.dataFrame.analytics.preview.get(id: self.id, ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.GetId(config: config))
    }

    public func callAsFunction(
        config: Elastic.Elasticsearch.MlPreviewDataFrameAnalyticsDataframePreviewConfig? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.Reply.CallAsFunctionId {
        try await self.contract.ml.dataFrame.analytics.preview(id: self.id, ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Preview.RequestValues.CallAsFunctionId(config: config))
    }
}
