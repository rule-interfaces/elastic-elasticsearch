public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Msearch {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Msearch {
    public var template: Elastic.Elasticsearch.Path.Msearch.Template { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Msearch.Template {
    public func get(
        _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetQuery,
        _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.template.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionQuery,
        _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.template(query, request)
    }
}
