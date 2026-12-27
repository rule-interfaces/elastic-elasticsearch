public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public struct Enable: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let username: String
    }
}

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public var enable: Elastic.Elasticsearch.Path.Security.User.Item.Enable { .init(contract: contract, username: username) }
}

extension Elastic.Elasticsearch.Path.Security.User.Item.Enable {
    public func callAsFunction(refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery.Refresh? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.enable(username: self.username, ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.CallAsFunctionQuery(refresh: refresh))
    }

    public func put(refresh: ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery.Refresh? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.enable.put(username: self.username, ElasticElasticsearchContracts7.Security.User.Enable.RequestValues.PutQuery(refresh: refresh))
    }
}
