import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path {
    public struct Mapping: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var mapping: Elastic.Elasticsearch.Path.Mapping { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Mapping {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetMappingIndexMappingRecord] {
        try await self.contract.mapping.get(
            ElasticElasticsearchContracts3.Mapping.Request.GetQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }
}
