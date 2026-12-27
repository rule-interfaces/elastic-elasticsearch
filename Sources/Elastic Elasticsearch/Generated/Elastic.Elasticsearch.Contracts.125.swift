public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let namespace: String
        package let service: String
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token {
    public func callAsFunction(_ name: String) -> Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token.Item {
        .init(contract: contract, namespace: namespace, service: service, name: name)
    }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential.Token.Item {
    public func clearCache() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.ClearCache {
        try await self.contract.security.service.credential.token.clearCache(namespace: self.namespace, service: self.service, name: self.name)
    }

    public func post(
        refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Post {
        try await self.contract.security.service.credential.token.post(
            namespace: self.namespace,
            service: self.service,
            name: self.name,
            ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.PostQuery(refresh: refresh)
        )
    }

    public func replace(
        refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Replace {
        try await self.contract.security.service.credential.token.replace(
            namespace: self.namespace,
            service: self.service,
            name: self.name,
            ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.ReplaceQuery(refresh: refresh)
        )
    }

    public func delete(
        refresh: ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery.Refresh? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Token.Reply.Delete {
        try await self.contract.security.service.credential.token.delete(
            namespace: self.namespace,
            service: self.service,
            name: self.name,
            ElasticElasticsearchContracts7.Security.Service.Credential.Token.Request.DeleteQuery(refresh: refresh)
        )
    }
}
