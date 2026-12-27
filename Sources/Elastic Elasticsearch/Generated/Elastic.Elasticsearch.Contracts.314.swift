public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item.Validate {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Validate {
    public var query: Elastic.Elasticsearch.Path.Item.Validate.Query { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Validate.Query {
    public func get(
        _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.GetIndex {
        try await self.contract.validate.query.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts3.Validate.Query.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.Validate.Query.Reply.CallAsFunctionIndex {
        try await self.contract.validate.query(index: self.index, query, request)
    }
}
