from run import solve


def test_queries():
    answers = [rows for _, rows in solve()]
    assert len(answers) == 5
    assert answers[1] == [("Dayo",)]
    assert answers[4] == [("Bola", "CSC205", 38)]
