import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Ilm {
    public struct Policy: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public var policy: Elastic.Elasticsearch.Path.Ilm.Policy { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Ilm.Policy {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IlmGetLifecycleLifecycle] {
        try await self.contract.ilm.policy.get(ElasticElasticsearchContracts2.Ilm.Policy.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
