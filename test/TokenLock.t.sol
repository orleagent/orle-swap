// SPDX-License-Identifier: MIT
pragma solidity 0.8.30;

import {Test} from "forge-std/Test.sol";
import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {OstraStake} from "../src/OstraStake.sol";

contract LockToken is ERC20 {
    constructor() ERC20("Local Lock Token", "LOCK") {
        _mint(msg.sender, 500_000 ether);
    }
}

contract TokenLockTest is Test {
    function testLockDiscountAndWithdrawalWithAnIndependentToken() public {
        LockToken token = new LockToken();
        OstraStake lock = new OstraStake(address(token));
        address trader = makeAddr("trader");
        address[] memory beneficiaries = new address[](2);
        beneficiaries[0] = address(this);
        beneficiaries[1] = trader;
        uint256 amount = lock.TIER2_AMOUNT();

        token.approve(address(lock), amount);
        lock.lock(amount, beneficiaries);
        assertEq(lock.feeBps(trader), lock.FEE_TIER2_BPS());
        assertEq(lock.lockedFor(trader), amount);

        (, uint40 unlockAt,) = lock.positionOf(address(this));
        vm.expectRevert(abi.encodeWithSelector(OstraStake.StillLocked.selector, unlockAt));
        lock.withdraw();
        vm.warp(unlockAt);
        lock.withdraw();

        assertEq(lock.feeBps(trader), lock.FEE_BASE_BPS());
        assertEq(token.balanceOf(address(this)), 500_000 ether);
    }
}
