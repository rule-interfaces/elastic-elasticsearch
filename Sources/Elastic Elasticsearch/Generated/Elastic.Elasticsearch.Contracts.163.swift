public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Transform {
    public struct Upgrade: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Transform {
    public var upgrade: Elastic.Elasticsearch.Path.Transform.Upgrade { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Transform.Upgrade {
    public func callAsFunction(dryRun: Bool? = nil, timeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts8.Transform.Upgrade.Reply.CallAsFunction {
        try await self.contract.transform.upgrade(ElasticElasticsearchContracts8.Transform.Upgrade.RequestValues.CallAsFunctionQuery(dryRun: dryRun, timeout: timeout))
    }
}
