public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.ComponentTemplate {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.ComponentTemplate {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.ComponentTemplate.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.ComponentTemplate.Item {
    public func get(
        flatSettings: Bool? = nil,
        settingsFilter: ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery.SettingsFilter? = nil,
        includeDefaults: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.ComponentTemplate.Reply.GetName {
        try await self.contract.componentTemplate.get(
            name: self.name,
            ElasticElasticsearchContracts1.ComponentTemplate.Request.GetNameQuery(
                flatSettings: flatSettings,
                settingsFilter: settingsFilter,
                includeDefaults: includeDefaults,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }

    public func post(
        _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.PostQuery,
        _ request: ElasticElasticsearchContracts1.ComponentTemplate.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.post(name: self.name, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts1.ComponentTemplate.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts1.ComponentTemplate.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.replace(name: self.name, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.delete(name: self.name, ElasticElasticsearchContracts1.ComponentTemplate.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func head(masterTimeout: String? = nil, local: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.componentTemplate.head(name: self.name, ElasticElasticsearchContracts1.ComponentTemplate.Request.HeadQuery(masterTimeout: masterTimeout, local: local))
    }
}
