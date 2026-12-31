import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Settings {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Settings {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Settings.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Settings.Item {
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
            name: self.name,
            ElasticElasticsearchContracts3.Settings.Request.GetNameQuery(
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
}
