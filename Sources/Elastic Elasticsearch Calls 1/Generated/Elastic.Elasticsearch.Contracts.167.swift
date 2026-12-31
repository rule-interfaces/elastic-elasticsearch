public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.IndexTemplate.Simulate.Item { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate.Item {
    public func callAsFunction(
        create: Bool? = nil,
        cause: String? = nil,
        masterTimeout: String? = nil,
        includeDefaults: Bool? = nil,
        allowAutoCreate: Bool? = nil,
        indexPatterns: Elastic.Elasticsearch.Indices? = nil,
        composedOf: [String]? = nil,
        template: Elastic.Elasticsearch.IndicesPutIndexTemplateIndexTemplateMapping? = nil,
        dataStream: Elastic.Elasticsearch.IndicesDataStreamVisibility? = nil,
        priority: Int64? = nil,
        version: Int64? = nil,
        meta: [String: JSON]? = nil,
        ignoreMissingComponentTemplates: [String]? = nil,
        deprecated: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionName {
        try await self.contract.indexTemplate.simulate(
            name: self.name,
            ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionNameQuery(create: create, cause: cause, masterTimeout: masterTimeout, includeDefaults: includeDefaults),
            ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionName(
                allowAutoCreate: allowAutoCreate,
                indexPatterns: indexPatterns,
                composedOf: composedOf,
                template: template,
                dataStream: dataStream,
                priority: priority,
                version: version,
                meta: meta,
                ignoreMissingComponentTemplates: ignoreMissingComponentTemplates,
                deprecated: deprecated
            )
        )
    }
}
