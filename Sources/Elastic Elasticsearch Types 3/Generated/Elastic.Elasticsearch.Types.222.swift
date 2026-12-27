public import Elastic_Elasticsearch_Types_1
public import Elastic_Elasticsearch_Types_2
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlAnomalyCause: Hashable, Sendable, JSON.Coded {
        public var probability: Double
        public var actual: [Double]?
        public var byFieldName: String?
        public var byFieldValue: String?
        public var correlatedByFieldValue: String?
        public var fieldName: String?
        public var function: String?
        public var functionDescription: String?
        public var geoResults: Elastic.Elasticsearch.MlGeoResults?
        public var influencers: [Elastic.Elasticsearch.MlInfluence]?
        public var overFieldName: String?
        public var overFieldValue: String?
        public var partitionFieldName: String?
        public var partitionFieldValue: String?
        public var typical: [Double]?

        public init(
            probability: Double,
            actual: [Double]? = nil,
            byFieldName: String? = nil,
            byFieldValue: String? = nil,
            correlatedByFieldValue: String? = nil,
            fieldName: String? = nil,
            function: String? = nil,
            functionDescription: String? = nil,
            geoResults: Elastic.Elasticsearch.MlGeoResults? = nil,
            influencers: [Elastic.Elasticsearch.MlInfluence]? = nil,
            overFieldName: String? = nil,
            overFieldValue: String? = nil,
            partitionFieldName: String? = nil,
            partitionFieldValue: String? = nil,
            typical: [Double]? = nil
        ) {
            self.probability = probability
            self.actual = actual
            self.byFieldName = byFieldName
            self.byFieldValue = byFieldValue
            self.correlatedByFieldValue = correlatedByFieldValue
            self.fieldName = fieldName
            self.function = function
            self.functionDescription = functionDescription
            self.geoResults = geoResults
            self.influencers = influencers
            self.overFieldName = overFieldName
            self.overFieldValue = overFieldValue
            self.partitionFieldName = partitionFieldName
            self.partitionFieldValue = partitionFieldValue
            self.typical = typical
        }
    }
}
