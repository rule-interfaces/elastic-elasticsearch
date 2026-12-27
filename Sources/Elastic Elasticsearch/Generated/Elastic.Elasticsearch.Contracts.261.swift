public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_4
public import JSON

extension Elastic.Elasticsearch.Path.Item.Create {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Create {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Create.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Create.Item {
    public func callAsFunction(
        _ query: ElasticElasticsearchContracts2.Create.RequestValues.CallAsFunctionQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.create(index: self.index, id: self.id, query, request)
    }

    public func put(_ query: ElasticElasticsearchContracts2.Create.RequestValues.PutQuery, _ request: JSON) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.WriteResponseBase {
        try await self.contract.create.put(index: self.index, id: self.id, query, request)
    }
}
