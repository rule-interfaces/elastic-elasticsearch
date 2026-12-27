public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_2

extension Elastic.Elasticsearch.Path.Security.User {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let username: String
    }
}

extension Elastic.Elasticsearch.Path.Security.User {
    public func callAsFunction(_ username: String) -> Elastic.Elasticsearch.Path.Security.User.Item { .init(contract: contract, username: username) }
}

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public func get(withProfileUid: Bool? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityUser] {
        try await self.contract.security.user.get(username: self.username, ElasticElasticsearchContracts7.Security.User.Request.GetUsernameQuery(withProfileUid: withProfileUid))
    }

    public func post(
        _ query: ElasticElasticsearchContracts7.Security.User.Request.PostQuery,
        _ request: ElasticElasticsearchContracts7.Security.User.Request.Post
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Post {
        try await self.contract.security.user.post(username: self.username, query, request)
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Security.User.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts7.Security.User.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Replace {
        try await self.contract.security.user.replace(username: self.username, query, request)
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.User.Reply.Delete {
        try await self.contract.security.user.delete(username: self.username, ElasticElasticsearchContracts7.Security.User.Request.DeleteQuery(refresh: refresh))
    }
}
