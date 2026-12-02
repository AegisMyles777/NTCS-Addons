
-- We override Real Sonar because we are based.
function RealSonar.GiveAffliction(character, identifier, strength)
    HF.AddAffliction(character, identifier,strength, character)
end