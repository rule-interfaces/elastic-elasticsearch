public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public struct Clone: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public var clone: Elastic.Elasticsearch.Path.Security.ApiKey.Clone { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey.Clone {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.CallAsFunction {
        try await self.contract.security.apiKey.clone(query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery,
        _ request: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.Put
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.Put {
        try await self.contract.security.apiKey.clone.put(query, request)
    }
}
