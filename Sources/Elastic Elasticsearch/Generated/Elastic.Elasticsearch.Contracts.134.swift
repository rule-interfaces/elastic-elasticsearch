public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Slm {
    public struct PolicyStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let policyId: String
    }
}

extension Elastic.Elasticsearch.Path.Slm {
    public func policy(_ policyId: String) -> Elastic.Elasticsearch.Path.Slm.PolicyStep { .init(contract: contract, policyId: policyId) }
}

extension Elastic.Elasticsearch.Path.Slm.PolicyStep {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.SlmSnapshotLifecycle] {
        try await self.contract.slm.policy.get(policyId: self.policyId, ElasticElasticsearchContracts7.Slm.Policy.Request.GetPolicyIdQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts7.Slm.Policy.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts7.Slm.Policy.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.slm.policy.replace(policyId: self.policyId, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.slm.policy.delete(policyId: self.policyId, ElasticElasticsearchContracts7.Slm.Policy.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
