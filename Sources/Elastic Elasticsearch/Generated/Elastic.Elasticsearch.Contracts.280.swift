public import Elastic_Elasticsearch_Calls_1
import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public struct Retry: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Ilm {
    public var retry: Elastic.Elasticsearch.Path.Item.Ilm.Retry { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Ilm.Retry {
    public func callAsFunction() async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase { try await self.contract.ilm.retry(index: self.index) }
}
