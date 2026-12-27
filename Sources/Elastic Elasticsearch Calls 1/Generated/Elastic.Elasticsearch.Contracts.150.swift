import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_3

extension Elastic.Elasticsearch.Path.DataStream {
    public struct Modify: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.DataStream {
    public var modify: Elastic.Elasticsearch.Path.DataStream.Modify { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.DataStream.Modify {
    public func callAsFunction(actions: [Elastic.Elasticsearch.IndicesModifyDataStreamAction]) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.AcknowledgedResponseBase {
        try await self.contract.dataStream.modify(ElasticElasticsearchContracts3.DataStream.Modify.RequestValues.CallAsFunction(actions: actions))
    }
}
