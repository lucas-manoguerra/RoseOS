//! Toolkit-independent UI contracts and design tokens.

/// Semantic spacing scale, expressed in logical pixels.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct Spacing {
    pub xs: f32,
    pub sm: f32,
    pub md: f32,
    pub lg: f32,
    pub xl: f32,
}

/// Initial RoseOS spacing tokens.
pub const SPACING: Spacing = Spacing {
    xs: 4.0,
    sm: 8.0,
    md: 12.0,
    lg: 20.0,
    xl: 32.0,
};
