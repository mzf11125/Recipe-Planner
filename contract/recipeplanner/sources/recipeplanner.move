// Copyright (c) Mysten Labs, Inc.
// Modifications Copyright (c) 2024 IOTA Stiftung
// SPDX-License-Identifier: Apache-2.0

/// Recipe Planner Contract
/// A shared object for managing recipeplanner.
/// Rules:
/// - anyone can create and share a recipeplanner
/// - owner can add items
/// - owner can remove items
/// - owner can query count
module recipeplanner::contract {
  /// A shared recipeplanner object.
  public struct Recipeplanner has key {
    id: UID,
    owner: address,
    recipe_count: u64
  }

  /// Create and share a Recipeplanner object.
  public fun create(ctx: &mut TxContext) {
    transfer::share_object(Recipeplanner {
      id: object::new(ctx),
      owner: ctx.sender(),
      recipe_count: 0
    })
  }

  /// Add an item (only owner can add)
  public fun add_recipe(manager: &mut Recipeplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    manager.recipe_count = manager.recipe_count + 1;
  }

  /// Remove an item (only owner can remove)
  public fun remove_recipe(manager: &mut Recipeplanner, ctx: &TxContext) {
    assert!(manager.owner == ctx.sender(), 0);
    assert!(manager.recipe_count > 0, 1);
    manager.recipe_count = manager.recipe_count - 1;
  }

  /// Get count
  public fun get_recipe_count(manager: &Recipeplanner): u64 {
    manager.recipe_count
  }
}
