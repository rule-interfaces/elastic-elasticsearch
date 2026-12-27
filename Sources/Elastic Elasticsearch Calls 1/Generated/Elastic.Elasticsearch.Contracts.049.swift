public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat {
    public struct Transforms: Sendable {
        package let contract: ElasticElasticsearchContracts.API
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public var transforms: Elastic.Elasticsearch.Path.Cat.Transforms { .init(contract: contract) }
}

extension Elastic.Elasticsearch.Path.Cat.Transforms {
    public func list(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
        size: Int64? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTransformsTransformsRecord] {
        try await self.contract.cat.transforms.list(
            ElasticElasticsearchContracts1.Cat.Transforms.Request.ListQuery(allowNoMatch: allowNoMatch, from: from, h: h, s: s, size: size, format: format, help: help, v: v, bytes: bytes, time: time)
        )
    }
}
