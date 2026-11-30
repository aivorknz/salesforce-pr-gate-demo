@IsTest
private class DemoGreetingTest {
    @IsTest
    static void returnsTheExpectedGreeting() {
        System.assertEquals('Hello, Salesforce', DemoGreeting.message());
    }
}
