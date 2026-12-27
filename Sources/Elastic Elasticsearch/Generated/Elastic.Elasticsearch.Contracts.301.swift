public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var settings: Elastic.Elasticsearch.Path.Item.Settings { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Settings {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        flatSettings: Bool? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesIndexState] {
        try await self.contract.settings.get(
            index: self.index,
            ElasticElasticsearchContracts3.Settings.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                flatSettings: flatSettings,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }

    public func replace(
        _ query: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndexQuery,
        _ request: ElasticElasticsearchContracts3.Settings.Request.ReplaceIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.settings.replace(index: self.index, query, request)
    }
}
