public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public struct IndexMetric: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let nodeId: String
        package let metric: String
        package let indexMetric: String
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item {
    public func indexMetric(_ metric: String, _ indexMetric: String) -> Elastic.Elasticsearch.Path.Nodes.Item.IndexMetric {
        .init(contract: contract, nodeId: nodeId, metric: metric, indexMetric: indexMetric)
    }
}

extension Elastic.Elasticsearch.Path.Nodes.Item.IndexMetric {
    public func get(
        completionFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fielddataFields: Elastic.Elasticsearch.FieldsForm? = nil,
        fields: Elastic.Elasticsearch.FieldsForm? = nil,
        groups: Bool? = nil,
        includeSegmentFileSizes: Bool? = nil,
        level: ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery.Level? = nil,
        timeout: String? = nil,
        types: [String]? = nil,
        includeUnloadedSegments: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.NodesStatsResponseBase {
        try await self.contract.nodes.stats.get(
            nodeId: self.nodeId,
            metric: self.metric,
            indexMetric: self.indexMetric,
            ElasticElasticsearchContracts6.Nodes.Stats.Request.GetNodeIdMetricIndexMetricQuery(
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
