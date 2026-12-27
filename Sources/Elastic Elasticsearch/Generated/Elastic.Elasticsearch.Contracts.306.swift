public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Segments: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var segments: Elastic.Elasticsearch.Path.Item.Segments { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Segments {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        includeAutoCalibration: Bool? = nil,
        vectorFormats: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Segments.Reply.GetIndex {
        try await self.contract.segments.get(
            index: self.index,
            ElasticElasticsearchContracts3.Segments.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                includeAutoCalibration: includeAutoCalibration,
                vectorFormats: vectorFormats
            )
        )
    }
}
