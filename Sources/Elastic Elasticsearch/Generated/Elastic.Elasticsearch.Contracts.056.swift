public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_1
public import JSON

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
        apiKey: String,
        refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery.Refresh? = nil,
        name: String? = nil,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.CallAsFunction {
        try await self.contract.security.apiKey.clone(
            ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunctionQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.CallAsFunction(apiKey: apiKey, name: name, expiration: expiration, metadata: metadata)
        )
    }

    public func put(
        apiKey: String,
        refresh: ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery.Refresh? = nil,
        name: String? = nil,
        expiration: Elastic.Elasticsearch.Duration? = nil,
        metadata: [String: JSON]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Clone.Reply.Put {
        try await self.contract.security.apiKey.clone.put(
            ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.PutQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.ApiKey.Clone.RequestValues.Put(apiKey: apiKey, name: name, expiration: expiration, metadata: metadata)
        )
    }
}
