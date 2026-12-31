public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public struct Simulate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.IndexTemplate {
    public var simulate: Elastic.Elasticsearch.Path.IndexTemplate.Simulate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.IndexTemplate.Simulate {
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
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.IndexTemplate.Simulate.Reply.CallAsFunctionQuery {
        try await self.contract.indexTemplate.simulate(
            ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery2(create: create, cause: cause, masterTimeout: masterTimeout, includeDefaults: includeDefaults),
            ElasticElasticsearchContracts3.IndexTemplate.Simulate.RequestValues.CallAsFunctionQuery(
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
