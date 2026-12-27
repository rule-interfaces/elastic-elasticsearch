public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_7
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Slm.PolicyStep {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let policyId: String
    }
}

extension Elastic.Elasticsearch.Path.Slm.PolicyStep {
    public var execute: Elastic.Elasticsearch.Path.Slm.PolicyStep.Execute { .init(contract: contract, policyId: policyId) }
}

extension Elastic.Elasticsearch.Path.Slm.PolicyStep.Execute {
    public func callAsFunction(
        masterTimeout: String? = nil,
        timeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts7.Slm.Policy.Execute.Reply.CallAsFunction {
        try await self.contract.slm.policy.execute(
            policyId: self.policyId,
            ElasticElasticsearchContracts7.Slm.Policy.Execute.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, timeout: timeout)
        )
    }
}
