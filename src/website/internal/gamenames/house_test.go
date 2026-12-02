package gamenames

import "testing"

func TestHouse(t *testing.T) {
	for key, want := range map[string]string{
		"Land_i_House_Small_01_V1_F@3511_13012":  "Small house (grid 035 130)",
		"Land_i_Stone_HouseBig_V2_F@16000_17000": "Stone house (grid 160 170)",
		"Land_i_Garage_V1_F@99_5":                "Garage (grid 000 000)",
		"Land_i_House_Big_02_V3_F@bad":           "Large house",
		"kavala_townhouse":                       "Kavala townhouse",
	} {
		if got := House(key); got != want {
			t.Errorf("House(%q) = %q, want %q", key, got, want)
		}
	}
}
