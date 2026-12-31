public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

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
        template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping,
        create: Bool? = nil,
        cause: String? = nil,
        masterTimeout: String? = nil,
        version: Int64? = nil,
        meta: [String: JSON]? = nil,
        deprecated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.post(
            name: self.name,
            ElasticElasticsearchContracts1.ComponentTemplate.Request.PostQuery(create: create, cause: cause, masterTimeout: masterTimeout),
            ElasticElasticsearchContracts1.ComponentTemplate.Request.Post(template: template, version: version, meta: meta, deprecated: deprecated)
        )
    }

    public func replace(
        template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping,
        create: Bool? = nil,
        cause: String? = nil,
        masterTimeout: String? = nil,
        version: Int64? = nil,
        meta: [String: JSON]? = nil,
        deprecated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.replace(
            name: self.name,
            ElasticElasticsearchContracts1.ComponentTemplate.Request.ReplaceQuery(create: create, cause: cause, masterTimeout: masterTimeout),
            ElasticElasticsearchContracts1.ComponentTemplate.Request.Replace(template: template, version: version, meta: meta, deprecated: deprecated)
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.componentTemplate.delete(name: self.name, ElasticElasticsearchContracts1.ComponentTemplate.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func head(masterTimeout: String? = nil, local: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.componentTemplate.head(name: self.name, ElasticElasticsearchContracts1.ComponentTemplate.Request.HeadQuery(masterTimeout: masterTimeout, local: local))
    }
}
