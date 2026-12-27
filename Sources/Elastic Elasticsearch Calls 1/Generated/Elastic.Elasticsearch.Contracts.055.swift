public import Elastic_Elasticsearch_Contracts_1
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1

extension Elastic.Elasticsearch.Path.Cat {
    public struct Transform: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let transformId: String
    }
}

extension Elastic.Elasticsearch.Path.Cat {
    public func transform(_ transformId: String) -> Elastic.Elasticsearch.Path.Cat.Transform { .init(contract: contract, transformId: transformId) }
}

extension Elastic.Elasticsearch.Path.Cat.Transform {
    public func list(
        allowNoMatch: Bool? = nil,
        from: Int64? = nil,
        h: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
        s: Elastic.Elasticsearch.CatTypesCatTransformColumnsForm? = nil,
        size: Int64? = nil,
        format: String? = nil,
        help: Bool? = nil,
        v: Bool? = nil,
        bytes: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Bytes? = nil,
        time: ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery.Time? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [Elastic.Elasticsearch.CatTransformsTransformsRecord] {
        try await self.contract.cat.transforms.list(
            transformId: self.transformId,
            ElasticElasticsearchContracts1.Cat.Transforms.Request.ListTransformIdQuery(
                allowNoMatch: allowNoMatch,
                from: from,
                h: h,
                s: s,
                size: size,
                format: format,
                help: help,
                v: v,
                bytes: bytes,
                time: time
            )
        )
    }
}
