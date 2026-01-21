const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("SimpleStorage", function () {
  let simpleStorage;
  let owner;
  let addr1;

  beforeEach(async function () {
    [owner, addr1] = await ethers.getSigners();

    const SimpleStorage = await ethers.getContractFactory("SimpleStorage");
    simpleStorage = await SimpleStorage.deploy();
    await simpleStorage.waitForDeployment();
  });

  describe("Deployment", function () {
    it("Should deploy successfully", async function () {
      expect(await simpleStorage.getAddress()).to.be.properAddress;
    });

    it("Should have initial value of 0", async function () {
      expect(await simpleStorage.get()).to.equal(0);
    });
  });

  describe("Set and Get", function () {
    it("Should set and get value correctly", async function () {
      const testValue = 42;
      
      await expect(simpleStorage.set(testValue))
        .to.emit(simpleStorage, "ValueChanged")
        .withArgs(testValue);

      expect(await simpleStorage.get()).to.equal(testValue);
    });

    it("Should allow anyone to set value", async function () {
      const testValue = 100;
      
      await simpleStorage.connect(addr1).set(testValue);
      expect(await simpleStorage.get()).to.equal(testValue);
    });

    it("Should update value correctly", async function () {
      await simpleStorage.set(10);
      expect(await simpleStorage.get()).to.equal(10);

      await simpleStorage.set(20);
      expect(await simpleStorage.get()).to.equal(20);
    });
  });
});

