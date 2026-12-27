public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path {
    public struct Segments: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var segments: Elastic.Elasticsearch.Path.Segments { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Segments {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        includeAutoCalibration: Bool? = nil,
        vectorFormats: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Segments.Reply.GetQuery {
        try await self.contract.segments.get(
            ElasticElasticsearchContracts3.Segments.Request.GetQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                includeAutoCalibration: includeAutoCalibration,
                vectorFormats: vectorFormats
            )
        )
    }
}
