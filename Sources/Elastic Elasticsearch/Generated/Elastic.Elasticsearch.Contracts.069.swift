public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public struct Grant: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public var grant: Elastic.Elasticsearch.Path.Security.ApiKey.Grant { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey.Grant {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Grant.Reply.CallAsFunction {
        try await self.contract.security.apiKey.grant(query, request)
    }
}
