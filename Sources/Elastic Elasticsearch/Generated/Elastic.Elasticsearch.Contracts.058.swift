public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Security.ApiKey.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey.Item {
    public func replace(
        roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil,
        metadata: [String: JSON]? = nil,
        expiration: Elastic.Elasticsearch.Duration? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Reply.ReplaceId {
        try await self.contract.security.apiKey.replace(
            id: self.id,
            ElasticElasticsearchContracts7.Security.ApiKey.Request.ReplaceId(roleDescriptors: roleDescriptors, metadata: metadata, expiration: expiration)
        )
    }
}
