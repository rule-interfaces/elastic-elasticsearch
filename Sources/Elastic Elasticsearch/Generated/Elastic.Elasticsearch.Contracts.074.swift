public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Security.CrossCluster.ApiKey.Item {
    public func replace(
        access: Elastic.Elasticsearch.SecurityAccess,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil,
        certificateIdentity: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Reply.Replace {
        try await self.contract.security.crossCluster.apiKey.replace(
            id: self.id,
            ElasticElasticsearchContracts7.Security.CrossCluster.ApiKey.Request.Replace(access: access, expiration: expiration, metadata: metadata, certificateIdentity: certificateIdentity)
        )
    }
}
