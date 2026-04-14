package performance;

import com.intuit.karate.gatling.PreDef._
import io.gatling.core.Predef._

class UsersSimulation extends Simulation {

  val protocol = karateProtocol()

  val users = scenario("Users")
    .exec(karateFeature("classpath:features/users.feature"))

  setUp(
    users.inject(
      rampUsers(10) during (10)
    )
  ).protocols(protocol)
}
