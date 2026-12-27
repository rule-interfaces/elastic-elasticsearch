public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Slm {
    public struct Policy: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public var policy: Elastic.Elasticsearch.Path.Slm.Policy { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Slm.Policy {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SlmSnapshotLifecycle] {
        try await self.contract.slm.policy.get(ElasticElasticsearchContracts7.Slm.Policy.Request.GetQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
