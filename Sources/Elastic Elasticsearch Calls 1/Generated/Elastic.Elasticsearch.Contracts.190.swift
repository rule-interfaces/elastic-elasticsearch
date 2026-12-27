public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Stats {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Stats {
    public func callAsFunction(_ metric: String) -> Elastic.Elasticsearch.Path.Stats.Item { .init(contract: contract, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Stats.Item {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        forbidClosedIndices: Bool? = nil,
        groups: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Groups? = nil,
        includeAutoCalibration: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        includeUnloadedSegments: Bool? = nil,
        level: ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetMetric {
        try await self.contract.stats.get(
            metric: self.metric,
            ElasticElasticsearchContracts3.Stats.Request.GetMetricQuery(
                completionFields: completionFields,
                expandWildcards: expandWildcards,
                fielddataFields: fielddataFields,
                fields: fields,
                forbidClosedIndices: forbidClosedIndices,
                groups: groups,
                includeAutoCalibration: includeAutoCalibration,
                includeSegmentFileSizes: includeSegmentFileSizes,
                includeUnloadedSegments: includeUnloadedSegments,
                level: level
            )
        )
    }
}
