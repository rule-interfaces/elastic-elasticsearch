public import Elastic_Elasticsearch_Types_1
public import JSON
public import JSON_Macros

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlGeoResults: Hashable, Sendable, JSON.Coded {
        public var actualPoint: String?
        public var typicalPoint: String?

        public init(actualPoint: String? = nil, typicalPoint: String? = nil) {
            self.actualPoint = actualPoint
            self.typicalPoint = typicalPoint
        }
    }
}

extension Elastic.Elasticsearch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MlInfluence: Hashable, Sendable, JSON.Coded {
        public var influencerFieldName: String
        public var influencerFieldValues: [String]

        public init(influencerFieldName: String, influencerFieldValues: [String]) {
            self.influencerFieldName = influencerFieldName
            self.influencerFieldValues = influencerFieldValues
        }
    }
}
