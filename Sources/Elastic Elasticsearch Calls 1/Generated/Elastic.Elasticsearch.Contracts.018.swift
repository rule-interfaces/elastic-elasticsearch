public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch.Path.Cat.Count {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Cat.Count {
    public func callAsFunction(_ index: String) -> Elastic.Elasticsearch.Path.Cat.Count.Item { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Cat.Count.Item {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord] {
        try await self.contract.cat.count.list(
            index: self.index,
            ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListIndexQuery(h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionIndexQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord] {
        try await self.contract.cat.count(index: self.index, query, request)
    }
}
