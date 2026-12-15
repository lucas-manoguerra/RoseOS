//! Desktop session lifecycle orchestration.

/// Lifecycle states for a graphical session.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SessionState {
    Starting,
    Running,
    Stopping,
    Stopped,
}
