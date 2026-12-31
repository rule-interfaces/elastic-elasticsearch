public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types_4

extension Elastic.Elasticsearch.Path.Rollup.Data {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Rollup.Data {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Rollup.Data.Item { .init(contract: contract, id: id) }
}

extension Elastic.Elasticsearch.Path.Rollup.Data.Item {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.RollupGetRollupCapsRollupCapabilities] { try await self.contract.rollup.data.get(id: self.id) }
}
