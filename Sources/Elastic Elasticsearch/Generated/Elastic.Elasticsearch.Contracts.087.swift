public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct DelegatePki: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var delegatePki: Elastic.Elasticsearch.Path.Security.DelegatePki { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.DelegatePki {
    public func callAsFunction(x509CertificateChain: [String]) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Security.DelegatePki.Reply.CallAsFunction {
        try await self.contract.security.delegatePki(ElasticElasticsearchContracts7.Security.DelegatePki.RequestValues.CallAsFunction(x509CertificateChain: x509CertificateChain))
    }
}
