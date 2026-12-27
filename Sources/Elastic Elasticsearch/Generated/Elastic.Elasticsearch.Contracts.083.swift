public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Security {
    public struct Service: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Security {
    public var service: Elastic.Elasticsearch.Path.Security.Service { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Security.Service {
    public func get(
        type: ElasticElasticsearchContracts7.Security.Service.Request.GetQuery.TypeValue? = nil,
        withProfileUid: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SecurityGetServiceAccountsServiceAccountInfo] {
        try await self.contract.security.service.get(ElasticElasticsearchContracts7.Security.Service.Request.GetQuery(type: type, withProfileUid: withProfileUid))
    }
}
