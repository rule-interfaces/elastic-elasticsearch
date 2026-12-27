public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import JSON

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public struct Disable: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let username: String
    }
}

extension Elastic.Elasticsearch.Path.Security.User.Item {
    public var disable: Elastic.Elasticsearch.Path.Security.User.Item.Disable { .init(contract: contract, username: username) }
}

extension Elastic.Elasticsearch.Path.Security.User.Item.Disable {
    public func callAsFunction(refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery.Refresh? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.disable(username: self.username, ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.CallAsFunctionQuery(refresh: refresh))
    }

    public func put(refresh: ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery.Refresh? = nil) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.security.user.disable.put(username: self.username, ElasticElasticsearchContracts7.Security.User.Disable.RequestValues.PutQuery(refresh: refresh))
    }
}
