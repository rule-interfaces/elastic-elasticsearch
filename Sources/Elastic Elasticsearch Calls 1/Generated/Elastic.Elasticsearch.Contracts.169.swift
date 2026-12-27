import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var template: Elastic.Elasticsearch.Path.Template { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Template {
    public func get(flatSettings: Bool? = nil, local: Bool? = nil, masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesTemplateMapping] {
        try await self.contract.template.get(ElasticElasticsearchContracts3.Template.RequestValues.GetQuery(flatSettings: flatSettings, local: local, masterTimeout: masterTimeout))
    }
}
