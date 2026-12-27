public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_2
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_3
public import JSON

extension Elastic.Elasticsearch.Path.Item.Source {
    public struct Item: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
        package let id: String
    }
}

extension Elastic.Elasticsearch.Path.Item.Source {
    public func callAsFunction(_ id: String) -> Elastic.Elasticsearch.Path.Item.Source.Item { .init(contract: contract, index: index, id: id) }
}

extension Elastic.Elasticsearch.Path.Item.Source.Item {
    public func get(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        version: Int64? = nil,
        versionType: ElasticElasticsearchContracts2.Source.Request.GetQuery.VersionType? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> JSON {
        try await self.contract.source.get(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Source.Request.GetQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                version: version,
                versionType: versionType
            )
        )
    }

    public func head(
        preference: String? = nil,
        realtime: Bool? = nil,
        refresh: Bool? = nil,
        routing: Elastic.Elasticsearch.TypesRoutingForm? = nil,
        source: Elastic.Elasticsearch.GlobalSearchTypesSourceConfigParamForm? = nil,
        sourceExcludes: Elastic.Elasticsearch.FieldsForm? = nil,
        sourceIncludes: Elastic.Elasticsearch.FieldsForm? = nil,
        version: Int64? = nil,
        versionType: ElasticElasticsearchContracts2.Source.Request.HeadQuery.VersionType? = nil
    ) async throws(Elastic.Elasticsearch.Failure) {
        try await self.contract.source.head(
            index: self.index,
            id: self.id,
            ElasticElasticsearchContracts2.Source.Request.HeadQuery(
                preference: preference,
                realtime: realtime,
                refresh: refresh,
                routing: routing,
                source: source,
                sourceExcludes: sourceExcludes,
                sourceIncludes: sourceIncludes,
                version: version,
                versionType: versionType
            )
        )
    }
}
