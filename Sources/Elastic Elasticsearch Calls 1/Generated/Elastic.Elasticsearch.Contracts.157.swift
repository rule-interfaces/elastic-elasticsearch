public import Elastic_Elasticsearch_Contracts_3
public import Elastic_Elasticsearch_Types_2
public import Elastic_Elasticsearch_Types_5
public import Elastic_Elasticsearch_Types_6
public import JSON

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public struct Mappings: Sendable {
        package let contract: ElasticElasticsearchContracts.API
        package let name: String
    }
}

extension Elastic.Elasticsearch.Path.DataStream.Item {
    public var mappings: Elastic.Elasticsearch.Path.DataStream.Item.Mappings { .init(contract: contract, name: name) }
}

extension Elastic.Elasticsearch.Path.DataStream.Item.Mappings {
    public func get(masterTimeout: String? = nil) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Get {
        try await self.contract.dataStream.mappings.get(name: self.name, ElasticElasticsearchContracts3.DataStream.Mappings.Request.GetQuery(masterTimeout: masterTimeout))
    }

    public func replace(
        dryRun: Bool? = nil,
        masterTimeout: String? = nil,
        timeout: String? = nil,
        allField: Elastic.Elasticsearch.MappingAllField? = nil,
        dateDetection: Bool? = nil,
        dynamic: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Dynamic? = nil,
        dynamicDateFormats: [String]? = nil,
        dynamicTemplates: [[String: Elastic.Elasticsearch.MappingDynamicTemplate]]? = nil,
        fieldNames: Elastic.Elasticsearch.MappingFieldNamesField? = nil,
        indexField: Elastic.Elasticsearch.MappingIndexField? = nil,
        meta: [String: JSON]? = nil,
        numericDetection: Bool? = nil,
        properties: [String: Elastic.Elasticsearch.MappingProperty]? = nil,
        routing: Elastic.Elasticsearch.MappingRoutingField? = nil,
        size: Elastic.Elasticsearch.MappingSizeField? = nil,
        source: Elastic.Elasticsearch.MappingSourceField? = nil,
        runtime: [String: Elastic.Elasticsearch.MappingRuntimeField]? = nil,
        enabled: Bool? = nil,
        subobjects: ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace.Subobjects? = nil,
        dataStreamTimestamp: Elastic.Elasticsearch.MappingDataStreamTimestamp? = nil
    ) async throws(Elastic.Elasticsearch.Failure) -> ElasticElasticsearchContracts3.DataStream.Mappings.Reply.Replace {
        try await self.contract.dataStream.mappings.replace(
            name: self.name,
            ElasticElasticsearchContracts3.DataStream.Mappings.Request.ReplaceQuery(dryRun: dryRun, masterTimeout: masterTimeout, timeout: timeout),
            ElasticElasticsearchContracts3.DataStream.Mappings.Request.Replace(
                allField: allField,
                dateDetection: dateDetection,
                dynamic: dynamic,
                dynamicDateFormats: dynamicDateFormats,
                dynamicTemplates: dynamicTemplates,
                fieldNames: fieldNames,
                indexField: indexField,
                meta: meta,
                numericDetection: numericDetection,
                properties: properties,
                routing: routing,
                size: size,
                source: source,
                runtime: runtime,
                enabled: enabled,
                subobjects: subobjects,
                dataStreamTimestamp: dataStreamTimestamp
            )
        )
    }
}
