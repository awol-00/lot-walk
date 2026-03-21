class AuditTemplate < ApplicationRecord
  has_many :audits

  validates :name, presence: true

  QUESTIONS = {
    q1: "Is the vehicle physically present?",
    q2: "Is it frontline ready — clean, detailed, no warning lights?",
    q3: "Are keys accounted for — primary and second key?",
    q4: "Does it need anything — open recon, mechanical, cosmetic issues?",
    q5: "Is it priced correctly for today's market?",
    q6: "Is the digital presence accurate — live online, photos current, price matches?",
    q7: "What is the exit strategy?",
    q8: "Notes"
  }.freeze

  QUESTION_OPTIONS = {
    q1: %w[yes no],
    q2: ["yes", "no", "needs attention"],
    q3: ["yes", "no", "primary only"],
    q4: %w[yes no],
    q5: ["yes", "no", "unknown"],
    q6: ["yes", "no", "unknown"],
    q7: ["retail", "wholesale", "CPO", "undecided"],
    q8: :text
  }.freeze

  def active_questions
    QUESTIONS.select { |key, _| send("#{key}_active") }
  end
end
