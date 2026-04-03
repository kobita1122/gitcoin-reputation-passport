const hre = require("hardhat");

async function main() {
  const Passport = await hre.ethers.getContractFactory("ReputationPassport");
  const passport = await Passport.deploy();

  await passport.waitForDeployment();
  console.log("Reputation Passport deployed to:", await passport.getAddress());

  // Setup weights
  const github = hre.ethers.id("github");
  const ens = hre.ethers.id("ens");
  
  await passport.setProviderWeight(github, 15);
  await passport.setProviderWeight(ens, 25);
  console.log("Provider weights initialized.");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
