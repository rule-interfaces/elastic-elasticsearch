public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path {
    public struct Query: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path {
    public var query: Elastic.Elasticsearch.Path.Query { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Query {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts2.Query.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.EsqlEsqlResult {
        try await self.contract.query(query, request)
    }
}
