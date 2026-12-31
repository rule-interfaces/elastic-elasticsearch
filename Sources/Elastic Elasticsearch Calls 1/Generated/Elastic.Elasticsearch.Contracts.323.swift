public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes.Item.Stats {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
        package let metric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.Stats {
    public func callAsFunction(_ metric: String) -> Elastic.Elasticsearch.Path.Nodes.Item.Stats.Item { .init(contract: contract, nodeId: nodeId, metric: metric) }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.Stats.Item {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        groups: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery.Level? = nil,
        timeout: String? = nil,
        types: [String]? = nil,
        includeUnloadedSegments: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase {
        try await self.contract.nodes.stats.get(
            nodeId: self.nodeId,
            metric: self.metric,
            ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricQuery(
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
