public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_5

extension Elastic.Elasticsearch.Path.Ilm {
    public struct PolicyStep: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let policy: String
    }
}

extension Elastic.Elasticsearch.Path.Ilm {
    public func policy(_ policy: String) -> Elastic.Elasticsearch.Path.Ilm.PolicyStep { .init(contract: contract, policy: policy) }
}

extension Elastic.Elasticsearch.Path.Ilm.PolicyStep {
    public func get(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IlmGetLifecycleLifecycle] {
        try await self.contract.ilm.policy.get(policy: self.policy, ElasticElasticsearchContracts2.Ilm.Policy.Request.GetPolicyQuery(masterTimeout: masterTimeout, timeout: timeout))
    }

    public func replace(
        _ query: ElasticElasticsearchContracts2.Ilm.Policy.Request.ReplaceQuery,
        _ request: ElasticElasticsearchContracts2.Ilm.Policy.Request.Replace
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ilm.policy.replace(policy: self.policy, query, request)
    }

    public func delete(masterTimeout: String? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.ilm.policy.delete(policy: self.policy, ElasticElasticsearchContracts2.Ilm.Policy.Request.DeleteQuery(masterTimeout: masterTimeout, timeout: timeout))
    }
}
