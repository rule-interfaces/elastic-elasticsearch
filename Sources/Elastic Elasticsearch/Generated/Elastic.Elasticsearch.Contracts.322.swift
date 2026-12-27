public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Item.Rollup {
    public struct Data: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Rollup {
    public var data: Elastic.Elasticsearch.Path.Item.Rollup.Data { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Rollup.Data {
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupIndexCapsIndexCapabilities] {
        try await self.contract.rollup.data.get(index: self.index)
    }
}
