public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct FieldCaps: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var fieldCaps: Elastic.Elasticsearch.Path.Item.FieldCaps { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.FieldCaps {
    public func get(
        _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndexQuery,
        _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.GetIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.GetIndex {
        try await self.contract.fieldCaps.get(index: self.index, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndexQuery,
        _ request: ElasticElasticsearchContracts2.FieldCaps.RequestValues.CallAsFunctionIndex
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts2.FieldCaps.Reply.CallAsFunctionIndex {
        try await self.contract.fieldCaps(index: self.index, query, request)
    }
}
