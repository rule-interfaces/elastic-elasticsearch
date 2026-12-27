public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security.ServiceStep {
    public struct Credential: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let namespace: String
        package let service: String
    }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep {
    public var credential: Elastic.Elasticsearch.Path.Security.ServiceStep.Credential { .init(contract: contract, namespace: namespace, service: service) }
}

extension Elastic.Elasticsearch.Path.Security.ServiceStep.Credential {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.Service.Credential.Reply.Get {
        try await self.contract.security.service.credential.get(namespace: self.namespace, service: self.service)
    }
}
