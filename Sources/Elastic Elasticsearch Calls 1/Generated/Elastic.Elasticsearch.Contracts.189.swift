public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var stats: Elastic.Elasticsearch.Path.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Stats {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        forbidClosedIndices: Bool? = nil,
        groups: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Groups? = nil,
        includeAutoCalibration: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        includeUnloadedSegments: Bool? = nil,
        level: ElasticElasticsearchContracts3.Stats.Request.GetQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetQuery {
        try await self.contract.stats.get(
            ElasticElasticsearchContracts3.Stats.Request.GetQuery(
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
