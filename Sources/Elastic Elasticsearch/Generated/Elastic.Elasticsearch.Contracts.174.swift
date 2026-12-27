public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Start: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var start: Elastic.Elasticsearch.Path.Watcher.Start { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Start {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.watcher.start(ElasticElasticsearchContracts8.Watcher.Start.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
