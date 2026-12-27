public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON

extension Elastic.Elasticsearch.Path.Cat {
    public struct Count: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var count: Elastic.Elasticsearch.Path.Cat.Count { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Count {
    public func list(
        h: Elastic.Elasticsearch.CatTypesCatCountColumnsForm? = nil,
        s: Elastic.Elasticsearch.NamesForm? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord] {
        try await self.contract.cat.count.list(ElasticElasticsearchContracts1.Cat.Count.RequestValues.ListQuery(h: h, s: s, format: format, help: help, v: v, bytes: bytes, time: time))
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts1.Cat.Count.RequestValues.CallAsFunctionQuery,
        _ request: JSON
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatCountCountRecord] {
        try await self.contract.cat.count(query, request)
    }
}
