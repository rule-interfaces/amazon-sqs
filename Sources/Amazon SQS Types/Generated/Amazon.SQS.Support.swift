extension Amazon.SQS {
    public static func origin(region: String = "us-east-1") -> String {
        "https://sqs.\(region).amazonaws.com"
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        "https://sqs.\(region).api.aws"
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        "https://sqs-fips.\(region).amazonaws.com"
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        "https://sqs-fips.\(region).api.aws"
    }
}
