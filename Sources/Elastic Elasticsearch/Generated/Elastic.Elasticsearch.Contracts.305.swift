public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_5
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Item.Msearch {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Msearch {
    public var template: Elastic.Elasticsearch.Path.Item.Msearch.Template { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Msearch.Template {
    public func get(
        _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.GetIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.template.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts5.Msearch.Template.RequestValues.CallAsFunctionIndexQuery,
        _ request: [Elastic.Elasticsearch.MsearchTemplateRequestItem]
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.MsearchMultiSearchResult {
        try await self.contract.msearch.template(index: self.index, query, request)
    }
}
