public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_8
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Watcher {
    public struct Stop: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Watcher {
    public var stop: Elastic.Elasticsearch.Path.Watcher.Stop { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Watcher.Stop {
    public func callAsFunction(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.watcher.stop(ElasticElasticsearchContracts8.Watcher.Stop.RequestValues.CallAsFunctionQuery(masterTimeout: masterTimeout))
    }
}
