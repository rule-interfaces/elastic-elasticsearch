public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Metric: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public func metric(_ metric: String) -> Elastic.Elasticsearch.Path.Item.Metric { .init(contract: contract, index: index, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Item.Metric {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        forbidClosedIndices: Bool? = nil,
        groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Groups? = nil,
        includeAutoCalibration: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        includeUnloadedSegments: Bool? = nil,
        level: ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetIndexMetric {
        try await self.contract.stats.get(
            index: self.index,
            metric: self.metric,
            ElasticElasticsearchContracts3.Stats.Request.GetIndexMetricQuery(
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
