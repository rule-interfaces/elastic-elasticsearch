public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Security {
    public struct Settings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var settings: Elastic.Elasticsearch.Path.Security.Settings { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Settings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Settings.Reply.Get {
        try await self.contract.security.settings.get(ElasticElasticsearchContracts7.Security.Settings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        masterTimeout: String? = nil,
        timeout: String? = nil,
        security: Elastic.Elasticsearch.SecuritySecuritySettings? = nil,
        securityProfile: Elastic.Elasticsearch.SecuritySecuritySettings? = nil,
        securityTokens: Elastic.Elasticsearch.SecuritySecuritySettings? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Settings.Reply.Replace {
        try await self.contract.security.settings.replace(
            ElasticElasticsearchContracts7.Security.Settings.Request.ReplaceQuery(masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts7.Security.Settings.Request.Replace(security: security, securityProfile: securityProfile, securityTokens: securityTokens)
        )
    }
}
