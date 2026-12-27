public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential {
    public struct Token: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let namespace: String
        package let service: String
    }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential {
    public var token: Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token { .init(contract: contract, namespace: namespace, service: service) }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token {
    public func create(
        refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Create {
        try await self.contract.security.service.credential.token.create(
            namespace: self.namespace,
            service: self.service,
            ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.CreateQuery(refresh: refresh)
        )
    }
}
