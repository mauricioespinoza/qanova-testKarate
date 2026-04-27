package runners;

import com.intuit.karate.junit5.Karate;

public class userRunner {
    @Karate.Test
    Karate testUsers() {
        //return Karate.run("classpath:features/users.feature");
        return Karate.run("classpath:features");
    }
}
