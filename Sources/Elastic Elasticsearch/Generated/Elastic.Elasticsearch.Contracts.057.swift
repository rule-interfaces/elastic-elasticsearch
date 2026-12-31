public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public struct Grant: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey {
    public var grant: Elastic.Elasticsearch.Path.Security.ApiKey.Grant { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.ApiKey.Grant {
    public func callAsFunction(
        apiKey: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKey,
        grantType: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction.GrantType,
        refresh: ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery.Refresh? = nil,
        accessToken: String? = nil,
        clientAuthentication: Elastic.Elasticsearch.SecurityGrantApiKeyGrantApiKeyClientAuthentication? = nil,
        serviceAccountToken: String? = nil,
        username: String? = nil,
        password: String? = nil,
        runAs: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.ApiKey.Grant.Reply.CallAsFunction {
        try await self.contract.security.apiKey.grant(
            ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunctionQuery(refresh: refresh),
            ElasticElasticsearchContracts7.Security.ApiKey.Grant.RequestValues.CallAsFunction(
                apiKey: apiKey,
                grantType: grantType,
                accessToken: accessToken,
                clientAuthentication: clientAuthentication,
                serviceAccountToken: serviceAccountToken,
                username: username,
                password: password,
                runAs: runAs
            )
        )
    }
}
