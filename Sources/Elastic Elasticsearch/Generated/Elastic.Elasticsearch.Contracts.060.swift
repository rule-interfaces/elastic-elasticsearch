public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Security.Profile {
    public struct Activate: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security.Profile {
    public var activate: Elastic.Elasticsearch.Path.Security.Profile.Activate { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Profile.Activate {
    public func callAsFunction(
        grantType: ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction.GrantType,
        accessToken: String? = nil,
        password: String? = nil,
        username: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.SecurityUserProfileWithMetadata {
        try await self.contract.security.profile.activate(
            ElasticElasticsearchContracts7.Security.Profile.Activate.RequestValues.CallAsFunction(grantType: grantType, accessToken: accessToken, password: password, username: username)
        )
    }
}
