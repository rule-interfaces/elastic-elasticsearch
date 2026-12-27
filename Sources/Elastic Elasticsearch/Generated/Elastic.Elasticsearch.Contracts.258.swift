public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Search {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Search {
    public var template: Elastic.Elasticsearch.Path.Item.Search.Template { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Search.Template {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.GetIndex {
        try await self.contract.search.template.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.CallAsFunctionIndex {
        try await self.contract.search.template(index: self.index, query, request)
    }
}
