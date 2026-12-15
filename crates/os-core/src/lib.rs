//! Shared domain types for RoseOS.

/// Identifies a running desktop session.
#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct SessionId(pub String);
