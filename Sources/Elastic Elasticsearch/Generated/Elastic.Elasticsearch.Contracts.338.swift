public import Byte
public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_6
public import Elastic_Elasticsearch_Types

extension Elastic.Elasticsearch.Path.Item {
    public struct Y: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let field: String
        package let zoom: Int64
        package let x: Int64
        package let y: Int64
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public func y(_ field: String, _ zoom: Int64, _ x: Int64, _ y: Int64) -> Elastic.Elasticsearch.Path.Item.Y { .init(contract: contract, index: index, field: field, zoom: zoom, x: x, y: y) }
}

extension Elastic.Elasticsearch.Path.Item.Y {
    public func get(
        _ query: ElasticElasticsearchContracts6.Mvt.RequestValues.GetQuery,
        _ request: ElasticElasticsearchContracts6.Mvt.RequestValues.Get
    ) async throws(Elastic.Elasticsearch.Failure) -> [Byte] {
        try await self.contract.mvt.get(index: self.index, field: self.field, zoom: self.zoom, x: self.x, y: self.y, query, request)
    }

    public func callAsFunction(
        _ query: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunctionQuery,
        _ request: ElasticElasticsearchContracts6.Mvt.RequestValues.CallAsFunction
    ) async throws(Elastic.Elasticsearch.Failure) -> [Byte] {
        try await self.contract.mvt(index: self.index, field: self.field, zoom: self.zoom, x: self.x, y: self.y, query, request)
    }
}
