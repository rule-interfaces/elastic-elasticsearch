public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public struct BulkUpdate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public var bulkUpdate: Elastic.Elasticsearch.Path.Security.ApiKey.BulkUpdate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey.BulkUpdate {
    public func create(
        ids: ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create.Ids,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil,
        roleDescriptors: [String: Elastic.Elasticsearch.SecurityRoleDescriptor]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Reply.Create {
        try await self.contract.security.apiKey.bulkUpdate.create(
            ElasticElasticsearchContracts7.Security.ApiKey.BulkUpdate.Request.Create(ids: ids, expiration: expiration, metadata: metadata, roleDescriptors: roleDescriptors)
        )
    }
}
