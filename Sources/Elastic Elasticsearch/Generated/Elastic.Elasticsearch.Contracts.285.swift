public import Elastic_Elasticsearch_Calls_1
public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_4
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.Item {
    public struct Mapping: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let index: String
    }
}

extension Elastic.Elasticsearch.Path.Item {
    public var mapping: Elastic.Elasticsearch.Path.Item.Mapping { .init(contract: contract, index: index) }
}

extension Elastic.Elasticsearch.Path.Item.Mapping {
    public func get(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        local: Bool? = nil,
        masterTimeout: String? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> [String: Elastic.Elasticsearch.IndicesGetMappingIndexMappingRecord] {
        try await self.contract.mapping.get(
            index: self.index,
            ElasticElasticsearchContracts3.Mapping.Request.GetIndexQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                local: local,
                masterTimeout: masterTimeout
            )
        )
    }

    public func create(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        writeIndexOnly: Bool? = nil,
        dateDetection: Bool? = nil,
        dynamic: ElasticElasticsearchContracts3.Mapping.Request.Create.Dynamic? = nil,
        dynamicDateFormats: [String]? = nil,
        dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
        fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
        meta: [String: JSON]? = nil,
        numericDetection: Bool? = nil,
        properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
        routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
        source: Elastic.Elasticsearch.MappingSourceField? = nil,
        runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase {
        try await self.contract.mapping.create(
            index: self.index,
            ElasticElasticsearchContracts3.Mapping.Request.CreateQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout,
                writeIndexOnly: writeIndexOnly
            ),
            ElasticElasticsearchContracts3.Mapping.Request.Create(
                dateDetection: dateDetection,
                dynamic: dynamic,
                dynamicDateFormats: dynamicDateFormats,
                dynamicTemplates: dynamicTemplates,
                fieldNames: fieldNames,
                meta: meta,
                numericDetection: numericDetection,
                properties: properties,
                routing: routing,
                source: source,
                runtime: runtime
            )
        )
    }

    public func replace(
        allowNoIndices: Bool? = nil,
        expandWildcards: Elastic.Elasticsearch.ExpandWildcardsForm? = nil,
        ignoreUnavailable: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        writeIndexOnly: Bool? = nil,
        dateDetection: Bool? = nil,
        dynamic: ElasticElasticsearchContracts3.Mapping.Request.Replace.Dynamic? = nil,
        dynamicDateFormats: [String]? = nil,
        dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
        fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
        meta: [String: JSON]? = nil,
        numericDetection: Bool? = nil,
        properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
        routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
        source: Elastic.Elasticsearch.MappingSourceField? = nil,
        runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> Elastic.Elasticsearch.IndicesResponseBase {
        try await self.contract.mapping.replace(
            index: self.index,
            ElasticElasticsearchContracts3.Mapping.Request.ReplaceQuery(
                allowNoIndices: allowNoIndices,
                expandWildcards: expandWildcards,
                ignoreUnavailable: ignoreUnavailable,
                masterTimeout: masterTimeout,
                timeout: timeout,
                writeIndexOnly: writeIndexOnly
            ),
            ElasticElasticsearchContracts3.Mapping.Request.Replace(
                dateDetection: dateDetection,
                dynamic: dynamic,
                dynamicDateFormats: dynamicDateFormats,
                dynamicTemplates: dynamicTemplates,
                fieldNames: fieldNames,
                meta: meta,
                numericDetection: numericDetection,
                properties: properties,
                routing: routing,
                source: source,
                runtime: runtime
            )
        )
    }
}
