public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public struct Explain: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item {
    public var explain: Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Explain { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Ml.DataFrame.Analytics.Item.Explain {
    public func get(
        source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
        dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
        analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
        description: String? = nil,
        modelMemoryLimit: String? = nil,
        maxNumThreads: Int64? = nil,
        analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
        allowLazyStart: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.GetId {
        try await self.contract.ml.dataFrame.analytics.explain.get(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.GetId(
                source: source,
                dest: dest,
                analysis: analysis,
                description: description,
                modelMemoryLimit: modelMemoryLimit,
                maxNumThreads: maxNumThreads,
                analyzedFields: analyzedFields,
                allowLazyStart: allowLazyStart
            )
        )
    }

    public func callAsFunction(
        source: Elastic.Elasticsearch.MlDataframeAnalyticsSource? = nil,
        dest: Elastic.Elasticsearch.MlDataframeAnalyticsDestination? = nil,
        analysis: Elastic.Elasticsearch.MlDataframeAnalysisContainer? = nil,
        description: String? = nil,
        modelMemoryLimit: String? = nil,
        maxNumThreads: Int64? = nil,
        analyzedFields: Elastic.Elasticsearch.MlDataframeAnalysisAnalyzedFields? = nil,
        allowLazyStart: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.Reply.CallAsFunctionId {
        try await self.contract.ml.dataFrame.analytics.explain(
            id: self.id,
            ElasticElasticsearchContracts5.Ml.DataFrame.Analytics.Explain.RequestValues.CallAsFunctionId(
                source: source,
                dest: dest,
                analysis: analysis,
                description: description,
                modelMemoryLimit: modelMemoryLimit,
                maxNumThreads: maxNumThreads,
                analyzedFields: analyzedFields,
                allowLazyStart: allowLazyStart
            )
        )
    }
}
