public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Validate {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Validate {
    public var query: Elastic.Elasticsearch.Path.Validate.Query { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Validate.Query {
    public func get(
        _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery2,
        _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetQuery {
        try await self.contract.validate.query.get(query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionQuery {
        try await self.contract.validate.query(query, request)
    }
}
