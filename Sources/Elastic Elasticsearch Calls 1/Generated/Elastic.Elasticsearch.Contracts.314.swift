public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes {
    public struct Stats: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Nodes {
    public var stats: Elastic.Elasticsearch.Path.Nodes.Stats { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Nodes.Stats {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        groups: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery.Level? = nil,
        timeout: String? = nil,
        types: [String]? = nil,
        includeUnloadedSegments: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase {
        try await self.contract.nodes.stats.get(
            ElasticElasticsearchContracts6.Nodes.Stats.Request.GetQuery(
                completionFields: completionFields,
                fielddataFields: fielddataFields,
                fields: fields,
                groups: groups,
                includeSegmentFileSizes: includeSegmentFileSizes,
                level: level,
                timeout: timeout,
                types: types,
                includeUnloadedSegments: includeUnloadedSegments
            )
        )
    }
}
