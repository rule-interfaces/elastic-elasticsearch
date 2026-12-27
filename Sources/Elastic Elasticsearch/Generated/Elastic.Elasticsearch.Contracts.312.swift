public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var stats: Elastic.Elasticsearch.Path.Item.Stats { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Stats {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        forbidClosedIndices: Bool? = nil,
        groups: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Groups? = nil,
        includeAutoCalibration: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        includeUnloadedSegments: Bool? = nil,
        level: ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery.Level? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Stats.Reply.GetIndexQuery {
        try await self.contract.stats.get(
            index: self.index,
            ElasticElasticsearchContracts3.Stats.Request.GetIndexQuery(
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
