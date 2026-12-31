public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Security.CrossCluster {
    public struct ApiKey: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.CrossCluster {
    public var apiKey: Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey {
    public func create(
        access: Elastic.Elasticsearch.SecurityAccess,
        name: String,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil,
        certificateIdentity: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply.Create {
        try await self.contract.security.crossCluster.apiKey.create(
            ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Create(access: access, name: name, expiration: expiration, metadata: metadata, certificateIdentity: certificateIdentity)
        )
    }
}
