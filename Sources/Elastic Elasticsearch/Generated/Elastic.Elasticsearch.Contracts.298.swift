public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item {
    public struct Mapping: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mapping: Elastic.Elasticsearch.Path.Item.Mapping { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetMappingIndexMappingRecord] {
        try await self.contract.mapping.get(
            index: self.index,
            ElasticElasticsearchContracts3.Mapping.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }

    public func create(
        _ query: ElasticElasticsearchContracts3.Mapping.Request.CreateQuery,
        _ request: ElasticElasticsearchContracts3.Mapping.Request.Create
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase {
        try await self.contract.mapping.create(index: self.index, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.Mapping.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts3.Mapping.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase {
        try await self.contract.mapping.replace(index: self.index, query, request)
    }
}
