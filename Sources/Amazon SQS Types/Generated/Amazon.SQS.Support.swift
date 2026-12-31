extension Amazon.SQS {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(26 + region.utf8.count)
        address += "https://sqs."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(20 + region.utf8.count)
        address += "https://sqs."
        address += region
        address += ".api.aws"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(31 + region.utf8.count)
        address += "https://sqs-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(25 + region.utf8.count)
        address += "https://sqs-fips."
        address += region
        address += ".api.aws"
        return address
    }
}
