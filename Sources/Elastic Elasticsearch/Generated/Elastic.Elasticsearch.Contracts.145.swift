public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.Ssl {
    public struct Certificates: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ssl {
    public var certificates: Elastic.Elasticsearch.Path.Ssl.Certificates { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ssl.Certificates {
    public func list() async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.SslCertificatesCertificateInformation] { try await self.contract.ssl.certificates.list() }
}
