public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Query {
    public struct Async: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Query {
    public var async: Elastic.Elasticsearch.Path.Query.Async { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query.Async {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Query.Async.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlAsyncEsqlResult {
        try await self.contract.query.async(query, request)
    }
}
