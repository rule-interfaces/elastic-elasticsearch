public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Search {
    public struct Template: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Search {
    public var template: Elastic.Elasticsearch.Path.Search.Template { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Search.Template {
    public func get(
        _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.GetQuery {
        try await self.contract.search.template.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts1.Search.Template.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts1.Search.Template.Reply.CallAsFunctionQuery {
        try await self.contract.search.template(query, request)
    }
}
