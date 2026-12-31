import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_6

extension Elastic.Elasticsearch.Path.Mapping {
    public struct Fields: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let fields: String
    }
}

extension Elastic.Elasticsearch.Path.Mapping {
    public func fields(_ fields: String) -> Elastic.Elasticsearch.Path.Mapping.Fields { .init(contract: contract, fields: fields) }
}

extension Elastic.Elasticsearch.Path.Mapping.Fields {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        includeDefaults: Bool? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetFieldMappingTypeFieldMappings] {
        try await self.contract.mapping.field.get(
            fields: self.fields,
            ElasticElasticsearchContracts3.Mapping.Field.Request.GetFieldsQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                includeDefaults: includeDefaults
            )
        )
    }
}
