// contracts/token/modules/interfaces/ITaxation.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface ITaxation {
  error InvalidTaxRate(uint256 taxRate);
  error InvalidCollectionFrequency(uint256 collectionFrequency);
  error WithdrawalExceedsDeposit(
    uint256 tokenId,
    uint256 requested,
    uint256 available
  );
  error WithdrawalToContract(uint256 tokenId);

  //////////////////////////////
  /// External Methods
  //////////////////////////////

  /// @notice Enables owner to withdraw some amount of their deposit.
  /// @param tokenId_ ID of token to withdraw against.
  /// @param wei_ Amount of Wei to withdraw.
  function withdrawDeposit(uint256 tokenId_, uint256 wei_) external;

  /// @notice Enables owner to withdraw their entire deposit.
  /// @param tokenId_ ID of token to withdraw against.
  function exit(uint256 tokenId_) external;

  /// @notice Increases owner's deposit by `msg.value` Wei.
  /// @param tokenId_ ID of token.
  function deposit(uint256 tokenId_) external payable;

  //////////////////////////////
  /// Taxation Getters
  //////////////////////////////

  /// @notice Returns the amount of tax collected since last transfer of a token.
  /// @param tokenId_ ID of token.
  /// @return Amount in Wei.
  function taxCollectedSinceLastTransferOf(uint256 tokenId_)
    external
    view
    returns (uint256);

  /// @notice Gets the tax rate of a given token
  /// @param tokenId_ Id of token to query for
  /// @return Tax rate as int
  function taxRateOf(uint256 tokenId_) external view returns (uint256);

  /// @notice Gets the tax period of a given token
  /// @param tokenId_ Id of token to query for
  /// @return Tax period in seconds.
  function collectionFrequencyOf(uint256 tokenId_)
    external
    view
    returns (uint256);

  /// @notice Calculates tax for an elapsed duration before ownership exemptions.
  /// @param tokenId_ ID of token requesting amount for.
  /// @param time_ Elapsed seconds.
  /// @return taxDue Tax Due in Wei.
  function taxOwedSince(uint256 tokenId_, uint256 time_)
    external
    view
    returns (uint256 taxDue);

  /// @notice Public method for the tax owed. Returns with the current time.
  /// for use calculating expected tax obligations.
  /// @param tokenId_ ID of token requesting amount for.
  /// @return amount Tax Due in Wei.
  /// @return timestamp Now as Unix timestamp.
  function taxOwed(uint256 tokenId_)
    external
    view
    returns (uint256 amount, uint256 timestamp);

  /// @notice Last colllection time getter.
  /// @param tokenId_ ID of token to query for.
  /// @return Timestamp.
  function lastCollectionTimeOf(uint256 tokenId_)
    external
    view
    returns (uint256);

  //////////////////////////////
  /// Deposit Getters
  //////////////////////////////

  /// @notice Gets current deposit for a given token ID.
  /// @param tokenId_ ID of token requesting deposit for.
  /// @return Deposit in Wei.
  function depositOf(uint256 tokenId_) external view returns (uint256);

  /// @notice The amount of deposit that is withdrawable i.e. any deposited amount greater
  /// than the taxable amount owed.
  /// @param tokenId_ ID of token requesting withdrawable deposit for.
  /// @return amount in Wei.
  function withdrawableDeposit(uint256 tokenId_)
    external
    view
    returns (uint256);

  //////////////////////////////
  /// Foreclosure Getters
  //////////////////////////////

  /// @notice Returns whether tax owed is at least the deposit.
  /// @dev This can be true before collection transfers ownership.
  /// @param tokenId_ ID of token requesting foreclosure status for.
  /// @return Returns boolean indicating whether or not the contract is foreclosed.
  function foreclosed(uint256 tokenId_) external view returns (bool);

  /// @notice First Unix second when tax reaches the deposit under current terms.
  /// @dev An empty deposit returns the last collection time. A positive deposit
  /// that accrues no tax returns type(uint256).max. The taxable base and final
  /// timestamp must each fit in uint256.
  /// @param tokenId_ ID of token requesting foreclosure time for.
  /// @return Foreclosure timestamp or type(uint256).max if tax cannot accrue.
  function foreclosureTime(uint256 tokenId_) external view returns (uint256);
}
