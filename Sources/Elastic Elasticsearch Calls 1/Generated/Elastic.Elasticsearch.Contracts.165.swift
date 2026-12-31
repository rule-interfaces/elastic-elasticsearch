public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.SimulateIndex.Item {
    public func callAsFunction(
        indexPatterns: Elastic.Elasticsearch.Names,
        composedOf: [String],
        create: Bool? = nil,
        cause: String? = nil,
        masterTimeout: String? = nil,
        includeDefaults: Bool? = nil,
        template: Elastic.Elasticsearch.IndicesIndexTemplateSummary? = nil,
        version: Int64? = nil,
        priority: Int64? = nil,
        meta: [String: JSON]? = nil,
        allowAutoCreate: Bool? = nil,
        dataStream: Elastic.Elasticsearch.IndicesIndexTemplateDataStreamConfiguration? = nil,
        deprecated: Bool? = nil,
        ignoreMissingComponentTemplates: Elastic.Elasticsearch.Names? = nil,
        createdDate: Elastic.Elasticsearch.DateTime? = nil,
        createdDateMillis: Int64? = nil,
        modifiedDate: Elastic.Elasticsearch.DateTime? = nil,
        modifiedDateMillis: Int64? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.Reply.CallAsFunction {
        try await self.contract.indexTemplate.simulateIndex(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunctionQuery(create: create, cause: cause, masterTimeout: masterTimeout, includeDefaults: includeDefaults),
            ElasticElasticsearchContracts3.IndexTemplate.SimulateIndex.RequestValues.CallAsFunction(
                indexPatterns: indexPatterns,
                composedOf: composedOf,
                template: template,
                version: version,
                priority: priority,
                meta: meta,
                allowAutoCreate: allowAutoCreate,
                dataStream: dataStream,
                deprecated: deprecated,
                ignoreMissingComponentTemplates: ignoreMissingComponentTemplates,
                createdDate: createdDate,
                createdDateMillis: createdDateMillis,
                modifiedDate: modifiedDate,
                modifiedDateMillis: modifiedDateMillis
            )
        )
    }
}
