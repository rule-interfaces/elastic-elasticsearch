public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Rollup {
    public struct Data: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Rollup {
    public var data: Elastic.Elasticsearch.Path.Rollup.Data { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Rollup.Data {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilities] { try await self.contract.rollup.data.get() }
}
