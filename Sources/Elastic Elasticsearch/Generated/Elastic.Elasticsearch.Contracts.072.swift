public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Security.User {
    public struct Password: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public var password: Elastic.Elasticsearch.Path.Security.User.Password { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.User.Password {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery2,
        _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.CallAsFunctionQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password(query, request)
    }

    public func put(
        _ query: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery2,
        _ request: ElasticElasticsearchContracts7.Security.User.Password.RequestValues.PutQuery
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.password.put(query, request)
    }
}
