public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Enrich.Policy.Item {
    public struct Execute: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.Enrich.Policy.Item {
    public var execute: Elastic.Elasticsearch.Path.Enrich.Policy.Item.Execute { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.Enrich.Policy.Item.Execute {
    public func callAsFunction(
        masterTimeout: String? = nil,
        waitForCompletion: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.Enrich.Policy.Execute.Reply.CallAsFunction {
        try await self.contract.enrich.policy.execute(
            name: self.name,
            ElasticElasticsearchContracts2.Enrich.Policy.Execute.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout, waitForCompletion: waitForCompletion)
        )
    }
}
