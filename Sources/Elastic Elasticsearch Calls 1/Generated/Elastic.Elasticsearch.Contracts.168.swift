public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.IndexTemplate.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Item {
    public func get(
        local: Bool? = nil,
        flatSettings: Bool? = nil,
        masterTimeout: String? = nil,
        includeDefaults: Bool? = nil,
        includeManagedFields: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Reply.GetName {
        try await self.contract.indexTemplate.get(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.Request.GetNameQuery(
                local: local,
                flatSettings: flatSettings,
                masterTimeout: masterTimeout,
                includeDefaults: includeDefaults,
                includeManagedFields: includeManagedFields
            )
        )
    }

    public func post(
        create: Bool? = nil,
        masterTimeout: String? = nil,
        cause: String? = nil,
        indexPatterns: Elastic.Elasticsearch.Indices? = nil,
        composedOf: [String]? = nil,
        template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
        dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
        priority: Int64? = nil,
        version: Int64? = nil,
        meta: [String: JSON]? = nil,
        allowAutoCreate: Bool? = nil,
        ignoreMissingComponentTemplates: [String]? = nil,
        deprecated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.indexTemplate.post(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.Request.PostQuery(create: create, masterTimeout: masterTimeout, cause: cause),
            ElasticElasticsearchContracts3.IndexTemplate.Request.Post(
                indexPatterns: indexPatterns,
                composedOf: composedOf,
                template: template,
                dataStream: dataStream,
                priority: priority,
                version: version,
                meta: meta,
                allowAutoCreate: allowAutoCreate,
                ignoreMissingComponentTemplates: ignoreMissingComponentTemplates,
                deprecated: deprecated
            )
        )
    }

    public func replace(
        create: Bool? = nil,
        masterTimeout: String? = nil,
        cause: String? = nil,
        indexPatterns: Elastic.Elasticsearch.Indices? = nil,
        composedOf: [String]? = nil,
        template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
        dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
        priority: Int64? = nil,
        version: Int64? = nil,
        meta: [String: JSON]? = nil,
        allowAutoCreate: Bool? = nil,
        ignoreMissingComponentTemplates: [String]? = nil,
        deprecated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.indexTemplate.replace(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.Request.ReplaceQuery(create: create, masterTimeout: masterTimeout, cause: cause),
            ElasticElasticsearchContracts3.IndexTemplate.Request.Replace(
                indexPatterns: indexPatterns,
                composedOf: composedOf,
                template: template,
                dataStream: dataStream,
                priority: priority,
                version: version,
                meta: meta,
                allowAutoCreate: allowAutoCreate,
                ignoreMissingComponentTemplates: ignoreMissingComponentTemplates,
                deprecated: deprecated
            )
        )
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.indexTemplate.delete(name: self.name, ElasticElasticsearchContracts3.IndexTemplate.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func head(local: Bool? = nil, flatSettings: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.indexTemplate.head(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.Request.HeadQuery(local: local, flatSettings: flatSettings, masterTimeout: masterTimeout)
        )
    }
}
